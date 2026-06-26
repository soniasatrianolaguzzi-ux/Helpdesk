-- ================================================================
--  PR Chat — Esquema base
--
--  Modelo:
--   - User → equipo: solo role='user' puede iniciar conversaciones.
--     El equipo (admin/tecnico/senior) responde.
--   - Conversación libre, opcionalmente ligable a un ticket
--     (ticket_id nullable). Si se escala a ticket, el chat queda
--     conservado con status='escalated'.
--   - Realtime via Supabase Realtime (push instantáneo).
-- ================================================================


-- ─────────────────────────────────────────────────────────────────
-- 1) TABLA: chat_conversations
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE public.chat_conversations (
  id              BIGSERIAL PRIMARY KEY,
  initiator_id    UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  ticket_id       BIGINT REFERENCES public.tickets(id) ON DELETE SET NULL,
  subject         TEXT,
  status          TEXT NOT NULL DEFAULT 'open'
                  CHECK (status IN ('open', 'closed', 'escalated')),
  last_message_at TIMESTAMPTZ,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

COMMENT ON COLUMN public.chat_conversations.subject         IS 'Resumen opcional del hilo; si NULL la UI usa el primer mensaje truncado';
COMMENT ON COLUMN public.chat_conversations.ticket_id       IS 'Ticket asociado si la conversación se escaló';
COMMENT ON COLUMN public.chat_conversations.last_message_at IS 'Denormalizado para ordenar la bandeja sin subquery';

CREATE INDEX idx_conv_initiator    ON public.chat_conversations(initiator_id);
CREATE INDEX idx_conv_last_message ON public.chat_conversations(last_message_at DESC NULLS LAST);
CREATE INDEX idx_conv_ticket       ON public.chat_conversations(ticket_id) WHERE ticket_id IS NOT NULL;
CREATE INDEX idx_conv_status       ON public.chat_conversations(status);

CREATE TRIGGER chat_conversations_updated_at
  BEFORE UPDATE ON public.chat_conversations
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


-- ─────────────────────────────────────────────────────────────────
-- 2) TABLA: chat_messages
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE public.chat_messages (
  id              BIGSERIAL PRIMARY KEY,
  conversation_id BIGINT NOT NULL REFERENCES public.chat_conversations(id) ON DELETE CASCADE,
  sender_id       UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  content         TEXT NOT NULL CHECK (length(trim(content)) > 0),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  edited_at       TIMESTAMPTZ
);

CREATE INDEX idx_msg_conv_created ON public.chat_messages(conversation_id, created_at DESC);
CREATE INDEX idx_msg_sender       ON public.chat_messages(sender_id);


-- ─────────────────────────────────────────────────────────────────
-- 3) TABLA: chat_reads (para badge de no-leídos)
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE public.chat_reads (
  conversation_id BIGINT NOT NULL REFERENCES public.chat_conversations(id) ON DELETE CASCADE,
  user_id         UUID   NOT NULL REFERENCES public.profiles(id)            ON DELETE CASCADE,
  last_read_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (conversation_id, user_id)
);

COMMENT ON TABLE public.chat_reads IS 'Recibos de lectura. unread_count = mensajes con created_at > last_read_at';

CREATE INDEX idx_chat_reads_user ON public.chat_reads(user_id);


-- ─────────────────────────────────────────────────────────────────
-- 4) TRIGGER: bump last_message_at al insertar mensaje
-- ─────────────────────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.bump_conversation_last_message()
RETURNS TRIGGER
LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
  UPDATE public.chat_conversations
     SET last_message_at = NEW.created_at,
         updated_at      = NEW.created_at
   WHERE id = NEW.conversation_id;
  RETURN NEW;
END;
$$;

CREATE TRIGGER chat_messages_bump_conv
  AFTER INSERT ON public.chat_messages
  FOR EACH ROW EXECUTE FUNCTION public.bump_conversation_last_message();


-- ─────────────────────────────────────────────────────────────────
-- 5) RLS
-- ─────────────────────────────────────────────────────────────────
ALTER TABLE public.chat_conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.chat_messages      ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.chat_reads         ENABLE ROW LEVEL SECURITY;


-- ── chat_conversations ──
CREATE POLICY "conv_select"
  ON public.chat_conversations FOR SELECT TO authenticated
  USING (public.is_responsable() OR initiator_id = auth.uid());

CREATE POLICY "conv_insert_user"
  ON public.chat_conversations FOR INSERT TO authenticated
  WITH CHECK (
    initiator_id = auth.uid()
    AND (SELECT role FROM public.profiles WHERE id = auth.uid()) = 'user'
  );

CREATE POLICY "conv_update_responsable"
  ON public.chat_conversations FOR UPDATE TO authenticated
  USING (public.is_responsable())
  WITH CHECK (public.is_responsable());

CREATE POLICY "conv_delete_admin"
  ON public.chat_conversations FOR DELETE TO authenticated
  USING (public.is_admin());


-- ── chat_messages ──
CREATE POLICY "msg_select"
  ON public.chat_messages FOR SELECT TO authenticated
  USING (
    conversation_id IN (
      SELECT id FROM public.chat_conversations
       WHERE public.is_responsable() OR initiator_id = auth.uid()
    )
  );

CREATE POLICY "msg_insert"
  ON public.chat_messages FOR INSERT TO authenticated
  WITH CHECK (
    sender_id = auth.uid()
    AND (
      public.is_responsable()
      OR conversation_id IN (
        SELECT id FROM public.chat_conversations WHERE initiator_id = auth.uid()
      )
    )
  );

CREATE POLICY "msg_update_own"
  ON public.chat_messages FOR UPDATE TO authenticated
  USING (sender_id = auth.uid())
  WITH CHECK (sender_id = auth.uid());

CREATE POLICY "msg_delete_admin"
  ON public.chat_messages FOR DELETE TO authenticated
  USING (public.is_admin());


-- ── chat_reads ──
CREATE POLICY "reads_select_own"
  ON public.chat_reads FOR SELECT TO authenticated
  USING (user_id = auth.uid());

CREATE POLICY "reads_insert_own"
  ON public.chat_reads FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "reads_update_own"
  ON public.chat_reads FOR UPDATE TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());


-- ─────────────────────────────────────────────────────────────────
-- 6) REALTIME
-- ─────────────────────────────────────────────────────────────────
ALTER PUBLICATION supabase_realtime ADD TABLE public.chat_messages;
ALTER PUBLICATION supabase_realtime ADD TABLE public.chat_conversations;
