-- ================================================================
--  FIX: storage_select para bucket 'ticket-attachments'
--
--  Problema 1: El path de los adjuntos es 'tickets/{ticket_id}/{file}',
--  por lo que storage.foldername(name) devuelve {tickets, ticket_id}.
--  La policy original comparaba [1] (= literal 'tickets'), que nunca
--  cruzaba con un id, así que ningún usuario (excepto admin via
--  is_admin) podía leer sus propios adjuntos -> "No se pudo obtener
--  el archivo" al pulsar "Ver".
--
--  Problema 2: Solo admin tenía bypass. Los responsables (tecnico/
--  senior) no podían ver adjuntos de los tickets que gestionan.
--
--  Solución: usar [2] para extraer el ticket_id, y reemplazar
--  is_admin() por is_responsable() para alinearse con la policy
--  tickets_select (admin/tecnico/senior ven todo, user ve los suyos).
-- ================================================================

DROP POLICY IF EXISTS "storage_select" ON storage.objects;

CREATE POLICY "storage_select"
  ON storage.objects FOR SELECT TO authenticated
  USING (
    bucket_id = 'ticket-attachments'
    AND (
      public.is_responsable()
      OR (storage.foldername(name))[2] IN (
        SELECT id::text FROM public.tickets WHERE requester_id = auth.uid()
      )
    )
  );
