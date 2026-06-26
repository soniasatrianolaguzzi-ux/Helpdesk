-- ================================================================
--  FIX: Permitir a responsables (tecnico/senior) reasignar tickets
--  y crear notas internas. Antes solo el admin podía hacerlo, lo
--  que provocaba error 42501 (RLS) cuando un tecnico/senior usaba
--  los botones de "Reasignar" o "Nota interna" en TicketModal.
-- ================================================================

-- ── Helper: ¿el usuario tiene rol de soporte? ────────────────────
CREATE OR REPLACE FUNCTION public.is_responsable()
RETURNS BOOLEAN
LANGUAGE sql SECURITY DEFINER STABLE AS $$
  SELECT COALESCE(
    (SELECT role IN ('admin','tecnico','senior')
       FROM public.profiles
       WHERE id = auth.uid()),
    FALSE
  );
$$;


-- ── tickets: UPDATE permitido a admin + tecnico + senior ─────────
DROP POLICY IF EXISTS "tickets_update_admin" ON public.tickets;

CREATE POLICY "tickets_update_responsable"
  ON public.tickets FOR UPDATE TO authenticated
  USING (public.is_responsable())
  WITH CHECK (public.is_responsable());


-- ── ticket_comments: notas internas permitidas a responsables ────
-- Mantiene el resto de la lógica: usuarios solo pueden comentar
-- (no internas) en sus propios tickets.
DROP POLICY IF EXISTS "comments_insert" ON public.ticket_comments;

CREATE POLICY "comments_insert"
  ON public.ticket_comments FOR INSERT TO authenticated
  WITH CHECK (
    public.is_responsable()
    OR (
      is_internal = FALSE
      AND author_id = auth.uid()
      AND ticket_id IN (
        SELECT id FROM public.tickets WHERE requester_id = auth.uid()
      )
    )
  );
