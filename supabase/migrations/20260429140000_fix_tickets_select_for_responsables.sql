-- ================================================================
--  FIX: Ampliar policy SELECT de tickets para responsables
--
--  Problema: tras reasignar un ticket, PostgREST hace UPDATE..RETURNING *
--  y aplica la policy SELECT al row resultante. Si el responsable
--  reasigna a otra persona, deja de cumplir la policy SELECT
--  (assigned_to ya no es él) y el cliente recibe 403.
--
--  Solución: el equipo de soporte (admin/tecnico/senior) ve todos
--  los tickets. Los usuarios siguen viendo solo los propios.
--
--  También limpia la policy "tickets_update" (true/true) creada
--  manualmente desde el dashboard, que quedó duplicada con
--  tickets_update_responsable.
-- ================================================================

DROP POLICY IF EXISTS "tickets_update"   ON public.tickets;
DROP POLICY IF EXISTS "tickets_select"   ON public.tickets;

CREATE POLICY "tickets_select"
  ON public.tickets FOR SELECT TO authenticated
  USING (
    public.is_responsable()
    OR requester_id = auth.uid()
  );
