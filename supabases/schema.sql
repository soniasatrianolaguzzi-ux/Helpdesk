-- ================================================================
--  HELP DESK — Supabase Database Schema
--  Pegar en: Supabase Dashboard > SQL Editor > New Query
-- ================================================================


-- ── EXTENSIONES ──────────────────────────────────────────────────
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";   -- búsqueda full-text rápida


-- ================================================================
--  TIPOS ENUMERADOS
-- ================================================================

CREATE TYPE public.user_role AS ENUM (
  'user',   -- usuario final
  'admin'   -- administrador / soporte técnico
);

CREATE TYPE public.ticket_status AS ENUM (
  'open',          -- abierto
  'in-progress',   -- en progreso
  'resolved',      -- resuelto
  'closed',        -- cerrado
  'reopened'       -- reabierto
);

CREATE TYPE public.ticket_priority AS ENUM (
  'low',       -- baja
  'medium',    -- media
  'high',      -- alta
  'critical'   -- crítica
);

CREATE TYPE public.area_type AS ENUM (
  'desarrollo',
  'infraestructura'
);


-- ================================================================
--  TABLAS
-- ================================================================

-- ── 1. PROFILES ──────────────────────────────────────────────────
-- Extiende auth.users con datos del negocio.
-- Se crea automáticamente via trigger al registrar un usuario.
CREATE TABLE public.profiles (
  id         UUID              PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  name       TEXT              NOT NULL CHECK (char_length(trim(name)) >= 2),
  email      TEXT              NOT NULL UNIQUE,
  role       public.user_role  NOT NULL DEFAULT 'user',
  phone      TEXT,
  is_active  BOOLEAN           NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ       NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ       NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE  public.profiles            IS 'Perfiles de usuario extendidos desde auth.users';
COMMENT ON COLUMN public.profiles.role       IS 'user = usuario final | admin = soporte / administrador';
COMMENT ON COLUMN public.profiles.is_active  IS 'FALSE = cuenta desactivada, no puede iniciar sesión';


-- ── 2. CATEGORIES ────────────────────────────────────────────────
-- Sub-áreas disponibles para clasificar tickets.
CREATE TABLE public.categories (
  id         SERIAL            PRIMARY KEY,
  name       TEXT              NOT NULL UNIQUE,
  area       public.area_type  NOT NULL,
  is_active  BOOLEAN           NOT NULL DEFAULT TRUE,
  sort_order SMALLINT          NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ       NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE public.categories IS 'Sub-áreas para la clasificación de tickets';


-- ── 3. TICKETS ───────────────────────────────────────────────────
CREATE TABLE public.tickets (
  id              BIGSERIAL               PRIMARY KEY,

  -- Contenido
  subject         TEXT                    NOT NULL CHECK (char_length(trim(subject)) >= 5),
  description     TEXT                    NOT NULL CHECK (char_length(trim(description)) >= 10),

  -- Clasificación
  status          public.ticket_status    NOT NULL DEFAULT 'open',
  priority        public.ticket_priority  NOT NULL,
  area            public.area_type        NOT NULL,
  category_id     INTEGER                 REFERENCES public.categories(id) ON DELETE SET NULL,

  -- Solicitante (denormalizado para conservar historial aunque el usuario sea eliminado)
  requester_id    UUID                    REFERENCES public.profiles(id) ON DELETE SET NULL,
  requester_name  TEXT                    NOT NULL,
  requester_email TEXT                    NOT NULL,
  requester_phone TEXT,

  -- Asignación (debe ser un perfil con role = 'admin')
  assigned_to     UUID                    REFERENCES public.profiles(id) ON DELETE SET NULL,

  -- Tiempos clave
  created_at      TIMESTAMPTZ             NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ,
  resolved_at     TIMESTAMPTZ,    -- se llena automáticamente al pasar a 'resolved'
  closed_at       TIMESTAMPTZ     -- se llena automáticamente al pasar a 'closed'
);

COMMENT ON TABLE  public.tickets                IS 'Tickets de soporte técnico';
COMMENT ON COLUMN public.tickets.requester_name IS 'Nombre denormalizado para mantener historial';
COMMENT ON COLUMN public.tickets.assigned_to    IS 'FK al perfil del responsable asignado (role=admin)';
COMMENT ON COLUMN public.tickets.resolved_at    IS 'Timestamp automático al resolver el ticket';


-- ── 4. TICKET COMMENTS ───────────────────────────────────────────
CREATE TABLE public.ticket_comments (
  id          BIGSERIAL   PRIMARY KEY,
  ticket_id   BIGINT      NOT NULL REFERENCES public.tickets(id) ON DELETE CASCADE,
  author_id   UUID        REFERENCES public.profiles(id) ON DELETE SET NULL,
  author_name TEXT        NOT NULL,
  content     TEXT        NOT NULL CHECK (char_length(trim(content)) >= 1),
  is_internal BOOLEAN     NOT NULL DEFAULT FALSE,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE  public.ticket_comments             IS 'Comentarios y notas internas de tickets';
COMMENT ON COLUMN public.ticket_comments.is_internal IS 'TRUE = nota interna solo visible para admins';


-- ── 5. TICKET ATTACHMENTS ────────────────────────────────────────
CREATE TABLE public.ticket_attachments (
  id           BIGSERIAL   PRIMARY KEY,
  ticket_id    BIGINT      NOT NULL REFERENCES public.tickets(id) ON DELETE CASCADE,
  file_name    TEXT        NOT NULL,
  file_size    INTEGER     CHECK (file_size > 0),           -- bytes
  mime_type    TEXT,
  storage_path TEXT        NOT NULL,                        -- path en Supabase Storage
  uploaded_by  UUID        REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE  public.ticket_attachments              IS 'Archivos adjuntos almacenados en Supabase Storage';
COMMENT ON COLUMN public.ticket_attachments.storage_path IS 'Ruta relativa dentro del bucket ticket-attachments';


-- ── 6. TICKET STATUS HISTORY ─────────────────────────────────────
-- Registro de auditoría. Se inserta automáticamente via trigger.
CREATE TABLE public.ticket_status_history (
  id          BIGSERIAL               PRIMARY KEY,
  ticket_id   BIGINT                  NOT NULL REFERENCES public.tickets(id) ON DELETE CASCADE,
  from_status public.ticket_status,                         -- NULL en la primera inserción
  to_status   public.ticket_status    NOT NULL,
  changed_by  UUID                    REFERENCES public.profiles(id) ON DELETE SET NULL,
  note        TEXT,
  changed_at  TIMESTAMPTZ             NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE public.ticket_status_history IS 'Historial de cambios de estado (auditoría inmutable)';


-- ================================================================
--  ÍNDICES
-- ================================================================

-- tickets — columnas frecuentes en WHERE / ORDER BY
CREATE INDEX idx_tickets_requester_id  ON public.tickets(requester_id);
CREATE INDEX idx_tickets_assigned_to   ON public.tickets(assigned_to);
CREATE INDEX idx_tickets_status        ON public.tickets(status);
CREATE INDEX idx_tickets_priority      ON public.tickets(priority);
CREATE INDEX idx_tickets_category_id   ON public.tickets(category_id);
CREATE INDEX idx_tickets_area          ON public.tickets(area);
CREATE INDEX idx_tickets_created_at    ON public.tickets(created_at DESC);

-- búsqueda de texto en asunto (full-text con trigrams)
CREATE INDEX idx_tickets_subject_trgm
  ON public.tickets USING gin(subject gin_trgm_ops);

-- ticket_comments
CREATE INDEX idx_comments_ticket_id    ON public.ticket_comments(ticket_id);
CREATE INDEX idx_comments_is_internal  ON public.ticket_comments(is_internal);

-- ticket_attachments
CREATE INDEX idx_attachments_ticket_id ON public.ticket_attachments(ticket_id);

-- ticket_status_history
CREATE INDEX idx_history_ticket_id     ON public.ticket_status_history(ticket_id);
CREATE INDEX idx_history_changed_at    ON public.ticket_status_history(changed_at DESC);

-- profiles
CREATE INDEX idx_profiles_role         ON public.profiles(role);
CREATE INDEX idx_profiles_is_active    ON public.profiles(is_active);


-- ================================================================
--  FUNCIONES AUXILIARES
-- ================================================================

-- Devuelve TRUE si el usuario autenticado tiene rol 'admin'
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS BOOLEAN
LANGUAGE sql SECURITY DEFINER STABLE AS $$
  SELECT COALESCE(
    (SELECT role = 'admin' FROM public.profiles WHERE id = auth.uid()),
    FALSE
  );
$$;

-- Actualiza updated_at en cualquier tabla que lo tenga
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$;


-- ================================================================
--  TRIGGERS
-- ================================================================

-- ── T1: Crear perfil automáticamente al registrar usuario ────────
-- La app debe enviar { name, role } en options.data al hacer signUp
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  INSERT INTO public.profiles (id, name, email, role)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data ->> 'name', split_part(NEW.email, '@', 1)),
    NEW.email,
    COALESCE((NEW.raw_user_meta_data ->> 'role')::public.user_role, 'user')
  )
  ON CONFLICT (id) DO NOTHING;
  RETURN NEW;
END;
$$;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();


-- ── T2: updated_at automático en tickets y profiles ──────────────
CREATE TRIGGER tickets_updated_at
  BEFORE UPDATE ON public.tickets
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

CREATE TRIGGER profiles_updated_at
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


-- ── T3: Historial de estado + timestamps resolved_at / closed_at ─
CREATE OR REPLACE FUNCTION public.handle_ticket_status_change()
RETURNS TRIGGER
LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
  -- Solo actuar cuando el status realmente cambia
  IF OLD.status IS DISTINCT FROM NEW.status THEN

    -- Insertar registro de auditoría
    INSERT INTO public.ticket_status_history (ticket_id, from_status, to_status, changed_by)
    VALUES (NEW.id, OLD.status, NEW.status, auth.uid());

    -- Registrar cuándo se resolvió por primera vez
    IF NEW.status = 'resolved' AND (OLD.status IS NULL OR OLD.status <> 'resolved') THEN
      NEW.resolved_at = NOW();
    END IF;

    -- Registrar cuándo se cerró
    IF NEW.status = 'closed' AND (OLD.status IS NULL OR OLD.status <> 'closed') THEN
      NEW.closed_at = NOW();
    END IF;

    -- Si se reabre, limpiar resolved_at
    IF NEW.status = 'reopened' THEN
      NEW.resolved_at = NULL;
      NEW.closed_at   = NULL;
    END IF;

  END IF;

  RETURN NEW;
END;
$$;

CREATE TRIGGER on_ticket_status_change
  BEFORE UPDATE OF status ON public.tickets
  FOR EACH ROW EXECUTE FUNCTION public.handle_ticket_status_change();


-- ── T4: Insertar entrada inicial en historial al crear ticket ─────
CREATE OR REPLACE FUNCTION public.handle_ticket_created()
RETURNS TRIGGER
LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
  INSERT INTO public.ticket_status_history (ticket_id, from_status, to_status, changed_by, note)
  VALUES (NEW.id, NULL, NEW.status, auth.uid(), 'Ticket creado');
  RETURN NEW;
END;
$$;

CREATE TRIGGER on_ticket_created
  AFTER INSERT ON public.tickets
  FOR EACH ROW EXECUTE FUNCTION public.handle_ticket_created();


-- ================================================================
--  VISTAS
-- ================================================================

-- Vista completa de tickets con nombres de categoría y responsable
CREATE OR REPLACE VIEW public.v_tickets AS
SELECT
  t.id,
  t.subject,
  t.description,
  t.status,
  t.priority,
  t.area,
  t.requester_id,
  t.requester_name,
  t.requester_email,
  t.requester_phone,
  t.assigned_to,
  c.name                                                          AS category_name,
  p.name                                                          AS assigned_name,
  p.email                                                         AS assigned_email,
  t.created_at,
  t.updated_at,
  t.resolved_at,
  t.closed_at,
  -- Tiempo en horas desde creación hasta resolución (o hasta ahora si abierto)
  ROUND(
    EXTRACT(EPOCH FROM (COALESCE(t.resolved_at, NOW()) - t.created_at)) / 3600.0,
    1
  )                                                               AS hours_elapsed,
  (SELECT COUNT(*) FROM public.ticket_comments tc WHERE tc.ticket_id = t.id)
                                                                  AS comment_count,
  (SELECT COUNT(*) FROM public.ticket_attachments ta WHERE ta.ticket_id = t.id)
                                                                  AS attachment_count
FROM      public.tickets    t
LEFT JOIN public.categories c ON t.category_id = c.id
LEFT JOIN public.profiles   p ON t.assigned_to  = p.id;

COMMENT ON VIEW public.v_tickets IS 'Tickets enriquecidos con categoría y responsable';


-- Vista de estadísticas para el dashboard
CREATE OR REPLACE VIEW public.v_dashboard_stats AS
SELECT
  COUNT(*)                                                              AS total,
  COUNT(*) FILTER (WHERE status = 'open')                              AS open,
  COUNT(*) FILTER (WHERE status = 'in-progress')                      AS in_progress,
  COUNT(*) FILTER (WHERE status IN ('resolved', 'closed'))            AS resolved,
  COUNT(*) FILTER (WHERE status = 'reopened')                         AS reopened,
  COUNT(*) FILTER (WHERE created_at::DATE = CURRENT_DATE)             AS today,
  ROUND(
    COUNT(*) FILTER (WHERE status IN ('resolved','closed'))::NUMERIC
    / NULLIF(COUNT(*), 0) * 100.0, 1
  )                                                                    AS resolution_rate_pct,
  ROUND(
    AVG(EXTRACT(EPOCH FROM (resolved_at - created_at)) / 3600.0)
    FILTER (WHERE resolved_at IS NOT NULL), 1
  )                                                                    AS avg_resolution_hours
FROM public.tickets;

COMMENT ON VIEW public.v_dashboard_stats IS 'KPIs globales para el dashboard de administración';


-- Vista de rendimiento por responsable
CREATE OR REPLACE VIEW public.v_responsable_performance AS
SELECT
  p.id,
  p.name,
  p.email,
  COUNT(t.id)                                                          AS total_assigned,
  COUNT(t.id) FILTER (WHERE t.status IN ('resolved','closed'))        AS resolved,
  COUNT(t.id) FILTER (WHERE t.status = 'in-progress')                 AS in_progress,
  COUNT(t.id) FILTER (WHERE t.status IN ('open','reopened'))          AS pending,
  ROUND(
    COUNT(t.id) FILTER (WHERE t.status IN ('resolved','closed'))::NUMERIC
    / NULLIF(COUNT(t.id), 0) * 100.0, 1
  )                                                                    AS resolution_rate_pct,
  ROUND(
    AVG(EXTRACT(EPOCH FROM (t.resolved_at - t.created_at)) / 3600.0)
    FILTER (WHERE t.resolved_at IS NOT NULL), 1
  )                                                                    AS avg_resolution_hours
FROM       public.profiles p
LEFT JOIN  public.tickets  t ON t.assigned_to = p.id
WHERE      p.role = 'admin'
GROUP BY   p.id, p.name, p.email
ORDER BY   total_assigned DESC;

COMMENT ON VIEW public.v_responsable_performance IS 'KPIs por responsable para el dashboard';


-- ================================================================
--  ROW LEVEL SECURITY (RLS)
-- ================================================================

ALTER TABLE public.profiles              ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.categories            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tickets               ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ticket_comments       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ticket_attachments    ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ticket_status_history ENABLE ROW LEVEL SECURITY;


-- ── profiles ─────────────────────────────────────────────────────
-- Todos los autenticados pueden leer perfiles (necesario para listar responsables)
CREATE POLICY "profiles_select"
  ON public.profiles FOR SELECT TO authenticated
  USING (TRUE);

-- Cada usuario solo puede actualizar su propio perfil
CREATE POLICY "profiles_update_own"
  ON public.profiles FOR UPDATE TO authenticated
  USING (id = auth.uid())
  WITH CHECK (id = auth.uid());

-- Admins pueden actualizar cualquier perfil (activar/desactivar, cambiar rol)
CREATE POLICY "profiles_update_admin"
  ON public.profiles FOR UPDATE TO authenticated
  USING (public.is_admin());


-- ── categories ───────────────────────────────────────────────────
CREATE POLICY "categories_select"
  ON public.categories FOR SELECT TO authenticated
  USING (TRUE);

CREATE POLICY "categories_insert_admin"
  ON public.categories FOR INSERT TO authenticated
  WITH CHECK (public.is_admin());

CREATE POLICY "categories_update_admin"
  ON public.categories FOR UPDATE TO authenticated
  USING (public.is_admin());

CREATE POLICY "categories_delete_admin"
  ON public.categories FOR DELETE TO authenticated
  USING (public.is_admin());


-- ── tickets ──────────────────────────────────────────────────────
-- Admin ve todo; usuario solo ve sus propios tickets
CREATE POLICY "tickets_select"
  ON public.tickets FOR SELECT TO authenticated
  USING (
    public.is_admin()
    OR requester_id = auth.uid()
  );

-- Cualquier autenticado puede crear tickets (el requester_id debe ser el suyo)
CREATE POLICY "tickets_insert"
  ON public.tickets FOR INSERT TO authenticated
  WITH CHECK (
    public.is_admin()
    OR requester_id = auth.uid()
  );

-- Solo admins pueden modificar tickets (status, asignación, etc.)
CREATE POLICY "tickets_update_admin"
  ON public.tickets FOR UPDATE TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());

-- Solo admins pueden eliminar tickets
CREATE POLICY "tickets_delete_admin"
  ON public.tickets FOR DELETE TO authenticated
  USING (public.is_admin());


-- ── ticket_comments ──────────────────────────────────────────────
-- Admin ve todo; usuario solo ve comentarios públicos de sus tickets
CREATE POLICY "comments_select"
  ON public.ticket_comments FOR SELECT TO authenticated
  USING (
    public.is_admin()
    OR (
      is_internal = FALSE
      AND ticket_id IN (
        SELECT id FROM public.tickets WHERE requester_id = auth.uid()
      )
    )
  );

-- Usuarios pueden comentar en sus propios tickets (solo comentarios públicos)
-- Admins pueden comentar en cualquier ticket (incluyendo notas internas)
CREATE POLICY "comments_insert"
  ON public.ticket_comments FOR INSERT TO authenticated
  WITH CHECK (
    public.is_admin()
    OR (
      is_internal = FALSE
      AND author_id = auth.uid()
      AND ticket_id IN (
        SELECT id FROM public.tickets WHERE requester_id = auth.uid()
      )
    )
  );

-- Solo admins pueden eliminar comentarios
CREATE POLICY "comments_delete_admin"
  ON public.ticket_comments FOR DELETE TO authenticated
  USING (public.is_admin());


-- ── ticket_attachments ───────────────────────────────────────────
CREATE POLICY "attachments_select"
  ON public.ticket_attachments FOR SELECT TO authenticated
  USING (
    public.is_admin()
    OR ticket_id IN (
      SELECT id FROM public.tickets WHERE requester_id = auth.uid()
    )
  );

CREATE POLICY "attachments_insert"
  ON public.ticket_attachments FOR INSERT TO authenticated
  WITH CHECK (
    public.is_admin()
    OR (
      uploaded_by = auth.uid()
      AND ticket_id IN (
        SELECT id FROM public.tickets WHERE requester_id = auth.uid()
      )
    )
  );

CREATE POLICY "attachments_delete_admin"
  ON public.ticket_attachments FOR DELETE TO authenticated
  USING (public.is_admin());


-- ── ticket_status_history ────────────────────────────────────────
-- Solo lectura para usuarios / admins; escritura solo via trigger
CREATE POLICY "history_select"
  ON public.ticket_status_history FOR SELECT TO authenticated
  USING (
    public.is_admin()
    OR ticket_id IN (
      SELECT id FROM public.tickets WHERE requester_id = auth.uid()
    )
  );


-- ================================================================
--  STORAGE BUCKET
--  Ejecutar en: Supabase Dashboard > Storage, o con la Supabase CLI
-- ================================================================

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'ticket-attachments',
  'ticket-attachments',
  FALSE,          -- bucket privado
  10485760,       -- límite 10 MB por archivo
  ARRAY[
    'image/jpeg', 'image/png', 'image/gif', 'image/webp',
    'application/pdf',
    'application/msword',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'application/vnd.ms-excel',
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'text/plain', 'text/csv'
  ]
)
ON CONFLICT (id) DO NOTHING;

-- Políticas de Storage
CREATE POLICY "storage_upload"
  ON storage.objects FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'ticket-attachments');

-- Lectura: admin ve todo; usuario solo los archivos de sus tickets
CREATE POLICY "storage_select"
  ON storage.objects FOR SELECT TO authenticated
  USING (
    bucket_id = 'ticket-attachments'
    AND (
      public.is_admin()
      OR (storage.foldername(name))[1] IN (
        SELECT id::TEXT FROM public.tickets WHERE requester_id = auth.uid()
      )
    )
  );

CREATE POLICY "storage_delete_admin"
  ON storage.objects FOR DELETE TO authenticated
  USING (bucket_id = 'ticket-attachments' AND public.is_admin());
