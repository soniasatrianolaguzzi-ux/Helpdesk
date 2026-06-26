-- ================================================================
--  Restringir SELECT de tickets para tecnico y senior
--
--  Problema: la policy "tickets_select" anterior usaba
--  is_responsable() (admin/tecnico/senior), por lo que un tecnico
--  o senior podia LEER todos los tickets desde la base, aunque la
--  UI ya los filtra visualmente. Esto es una fuga de datos: con la
--  consola del navegador podian consultar tickets ajenos.
--
--  Regla nueva:
--    - admin            -> ve TODOS los tickets (is_admin()).
--    - tecnico / senior -> ven solo los asignados a ellos
--                          (assigned_to = auth.uid()) y los que
--                          ellos mismos crearon (requester_id).
--    - user             -> ve solo los que creo (requester_id).
--
--  Nota: la reasignacion sigue funcionando. updateTicket() hace
--  UPDATE sin .select(), asi que PostgREST no evalua la policy
--  SELECT sobre la fila resultante (no hay RETURNING). Al reasignar
--  un ticket a otra persona, este desaparece de la lista del
--  responsable en la siguiente recarga, que es justo lo deseado.
--
--  is_responsable() se mantiene: lo usan las policies de UPDATE de
--  tickets y de INSERT de comentarios internos.
-- ================================================================

DROP POLICY IF EXISTS "tickets_select" ON public.tickets;

CREATE POLICY "tickets_select"
  ON public.tickets FOR SELECT TO authenticated
  USING (
    public.is_admin()
    OR assigned_to = auth.uid()
    OR requester_id = auth.uid()
  );
