-- ================================================================
--  PR 1 — ITIL: Matriz Impacto × Urgencia + SLA (respuesta y resolución)
--
--  Aplica el modelo de Incident Management de ITIL:
--   - Prioridad ya no se elige a dedo: se calcula desde
--     (impact, urgency) según una matriz 3×3.
--   - Cada ticket tiene dos relojes de SLA:
--       * sla_response_due_at  -> primera respuesta del soporte
--       * sla_resolve_due_at   -> resolución completa
--   - Tiempos de SLA configurables vía tabla `sla_policies`
--     (solo admin la puede editar).
--   - Backfill: tickets existentes reciben impact/urgency derivados
--     de su priority actual, y se calculan sus SLAs hacia atrás.
--
--  No toca UI; PRs 2-5 cubren los cambios de frontend.
-- ================================================================


-- ================================================================
--  1. ENUMS NUEVOS
-- ================================================================

CREATE TYPE public.ticket_impact AS ENUM (
  'low',     -- afecta a 1 usuario
  'medium',  -- afecta a un equipo / área
  'high'     -- afecta a varias áreas o todo el negocio
);

CREATE TYPE public.ticket_urgency AS ENUM (
  'low',     -- puede esperar días
  'medium',  -- esta semana
  'high'     -- bloquea trabajo ahora
);


-- ================================================================
--  2. TABLA sla_policies (configuración por admin)
-- ================================================================

CREATE TABLE public.sla_policies (
  priority           public.ticket_priority PRIMARY KEY,
  response_minutes   INTEGER NOT NULL CHECK (response_minutes   > 0),
  resolution_minutes INTEGER NOT NULL CHECK (resolution_minutes > 0),
  updated_at         TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE  public.sla_policies                    IS 'Tiempos de SLA por prioridad — editable solo por admin';
COMMENT ON COLUMN public.sla_policies.response_minutes   IS 'Minutos máximos para la primera respuesta del soporte';
COMMENT ON COLUMN public.sla_policies.resolution_minutes IS 'Minutos máximos para resolver el ticket';

-- updated_at automático
CREATE TRIGGER sla_policies_updated_at
  BEFORE UPDATE ON public.sla_policies
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- Seed con valores por defecto (configurables luego desde la UI de admin)
INSERT INTO public.sla_policies (priority, response_minutes, resolution_minutes) VALUES
  ('critical',  30,  240),   -- 30 min / 4 h
  ('high',     120,  480),   --  2 h   / 8 h
  ('medium',   240, 1440),   --  4 h   / 24 h
  ('low',      480, 4320);   --  8 h   / 72 h


-- ================================================================
--  3. NUEVAS COLUMNAS EN tickets
-- ================================================================

-- Las columnas se agregan como NULL primero para poder hacer backfill,
-- y al final se les pone NOT NULL donde corresponde.

ALTER TABLE public.tickets
  ADD COLUMN impact                  public.ticket_impact,
  ADD COLUMN urgency                 public.ticket_urgency,
  ADD COLUMN sla_response_due_at     TIMESTAMPTZ,
  ADD COLUMN sla_resolve_due_at      TIMESTAMPTZ,
  ADD COLUMN first_response_at       TIMESTAMPTZ,
  ADD COLUMN sla_response_breached   BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN sla_resolve_breached    BOOLEAN NOT NULL DEFAULT FALSE;

COMMENT ON COLUMN public.tickets.impact                IS 'Impacto declarado por el solicitante (ITIL)';
COMMENT ON COLUMN public.tickets.urgency               IS 'Urgencia declarada por el solicitante (ITIL)';
COMMENT ON COLUMN public.tickets.sla_response_due_at   IS 'Fecha límite para la primera respuesta del soporte';
COMMENT ON COLUMN public.tickets.sla_resolve_due_at    IS 'Fecha límite para resolver el ticket';
COMMENT ON COLUMN public.tickets.first_response_at     IS 'Fecha del primer comentario público de un responsable';
COMMENT ON COLUMN public.tickets.sla_response_breached IS 'TRUE si venció sin respuesta';
COMMENT ON COLUMN public.tickets.sla_resolve_breached  IS 'TRUE si venció sin resolución';


-- ================================================================
--  4. FUNCIÓN: matriz Impacto × Urgencia → Prioridad (ITIL 3×3)
-- ================================================================
--
--                | Urg.Baja | Urg.Media | Urg.Alta
--   Imp.Alto     |  Media   |  Alta     | Crítica
--   Imp.Medio    |  Baja    |  Media    | Alta
--   Imp.Bajo     |  Baja    |  Baja     | Media
-- ================================================================

CREATE OR REPLACE FUNCTION public.fn_compute_priority(
  p_impact  public.ticket_impact,
  p_urgency public.ticket_urgency
)
RETURNS public.ticket_priority
LANGUAGE sql IMMUTABLE AS $$
  SELECT CASE
    WHEN p_impact = 'high'   AND p_urgency = 'high'   THEN 'critical'::public.ticket_priority
    WHEN p_impact = 'high'   AND p_urgency = 'medium' THEN 'high'
    WHEN p_impact = 'high'   AND p_urgency = 'low'    THEN 'medium'
    WHEN p_impact = 'medium' AND p_urgency = 'high'   THEN 'high'
    WHEN p_impact = 'medium' AND p_urgency = 'medium' THEN 'medium'
    WHEN p_impact = 'medium' AND p_urgency = 'low'    THEN 'low'
    WHEN p_impact = 'low'    AND p_urgency = 'high'   THEN 'medium'
    WHEN p_impact = 'low'    AND p_urgency = 'medium' THEN 'low'
    WHEN p_impact = 'low'    AND p_urgency = 'low'    THEN 'low'
  END;
$$;


-- ================================================================
--  5. TRIGGER: calcular priority + sla_*_due_at al crear/actualizar
-- ================================================================

CREATE OR REPLACE FUNCTION public.handle_ticket_priority_sla()
RETURNS TRIGGER
LANGUAGE plpgsql SECURITY DEFINER AS $$
DECLARE
  v_response_min  INTEGER;
  v_resolve_min   INTEGER;
BEGIN
  -- 1) Recalcular priority si tenemos impacto y urgencia
  IF NEW.impact IS NOT NULL AND NEW.urgency IS NOT NULL THEN
    NEW.priority := public.fn_compute_priority(NEW.impact, NEW.urgency);
  END IF;

  -- 2) En INSERT (o si la priority cambió), recalcular fechas SLA
  IF TG_OP = 'INSERT'
     OR OLD.priority IS DISTINCT FROM NEW.priority
  THEN
    SELECT response_minutes, resolution_minutes
      INTO v_response_min, v_resolve_min
      FROM public.sla_policies
     WHERE priority = NEW.priority;

    IF v_response_min IS NOT NULL THEN
      -- Si es INSERT usamos created_at (now), si es UPDATE preservamos
      -- el reloj original sumando el delta sobre created_at.
      NEW.sla_response_due_at := COALESCE(NEW.created_at, NOW())
                                 + (v_response_min || ' minutes')::INTERVAL;
      NEW.sla_resolve_due_at  := COALESCE(NEW.created_at, NOW())
                                 + (v_resolve_min  || ' minutes')::INTERVAL;
    END IF;
  END IF;

  RETURN NEW;
END;
$$;

CREATE TRIGGER tickets_priority_sla
  BEFORE INSERT OR UPDATE OF impact, urgency, priority ON public.tickets
  FOR EACH ROW EXECUTE FUNCTION public.handle_ticket_priority_sla();


-- ================================================================
--  6. TRIGGER: marcar first_response_at al primer comentario público
--             de un responsable (admin/tecnico/senior)
-- ================================================================

CREATE OR REPLACE FUNCTION public.handle_first_response()
RETURNS TRIGGER
LANGUAGE plpgsql SECURITY DEFINER AS $$
DECLARE
  v_author_role public.user_role;
BEGIN
  -- Solo nos interesan comentarios públicos (no internos)
  IF NEW.is_internal = TRUE THEN
    RETURN NEW;
  END IF;

  -- Verificar que el autor sea responsable
  SELECT role INTO v_author_role
    FROM public.profiles
   WHERE id = NEW.author_id;

  IF v_author_role NOT IN ('admin', 'tecnico', 'senior') THEN
    RETURN NEW;
  END IF;

  -- Llenar first_response_at solo si aún no estaba registrada
  UPDATE public.tickets
     SET first_response_at = NEW.created_at
   WHERE id = NEW.ticket_id
     AND first_response_at IS NULL;

  RETURN NEW;
END;
$$;

CREATE TRIGGER comments_first_response
  AFTER INSERT ON public.ticket_comments
  FOR EACH ROW EXECUTE FUNCTION public.handle_first_response();


-- ================================================================
--  7. FUNCIÓN: marcar SLAs vencidos (la llamará un job o el frontend)
-- ================================================================

CREATE OR REPLACE FUNCTION public.fn_refresh_sla_breaches()
RETURNS INTEGER
LANGUAGE plpgsql SECURITY DEFINER AS $$
DECLARE
  v_count INTEGER;
BEGIN
  -- Vencidos de respuesta: pasó la fecha y no hay first_response_at
  UPDATE public.tickets
     SET sla_response_breached = TRUE
   WHERE sla_response_breached = FALSE
     AND first_response_at IS NULL
     AND sla_response_due_at IS NOT NULL
     AND sla_response_due_at < NOW();

  GET DIAGNOSTICS v_count = ROW_COUNT;

  -- Vencidos de resolución: pasó la fecha y no hay resolved_at
  UPDATE public.tickets
     SET sla_resolve_breached = TRUE
   WHERE sla_resolve_breached = FALSE
     AND resolved_at IS NULL
     AND sla_resolve_due_at IS NOT NULL
     AND sla_resolve_due_at < NOW();

  RETURN v_count;
END;
$$;

COMMENT ON FUNCTION public.fn_refresh_sla_breaches IS
  'Marca SLAs vencidos. Llamar periódicamente (cron/edge function) o al cargar el dashboard.';


-- ================================================================
--  8. ÍNDICES nuevos
-- ================================================================

CREATE INDEX idx_tickets_impact              ON public.tickets(impact);
CREATE INDEX idx_tickets_urgency             ON public.tickets(urgency);
CREATE INDEX idx_tickets_sla_response_due    ON public.tickets(sla_response_due_at);
CREATE INDEX idx_tickets_sla_resolve_due     ON public.tickets(sla_resolve_due_at);
CREATE INDEX idx_tickets_sla_response_breach ON public.tickets(sla_response_breached) WHERE sla_response_breached = TRUE;
CREATE INDEX idx_tickets_sla_resolve_breach  ON public.tickets(sla_resolve_breached)  WHERE sla_resolve_breached  = TRUE;


-- ================================================================
--  9. RLS para sla_policies
-- ================================================================

ALTER TABLE public.sla_policies ENABLE ROW LEVEL SECURITY;

-- Lectura: cualquier usuario autenticado (la UI necesita los tiempos)
CREATE POLICY "sla_policies_select_authenticated"
  ON public.sla_policies FOR SELECT TO authenticated
  USING (TRUE);

-- Escritura: solo admin (UPDATE únicamente — no INSERT/DELETE; las filas
-- son fijas: una por valor de ticket_priority).
CREATE POLICY "sla_policies_update_admin"
  ON public.sla_policies FOR UPDATE TO authenticated
  USING (public.is_admin())
  WITH CHECK (public.is_admin());


-- ================================================================
-- 10. BACKFILL: tickets existentes reciben impact/urgency derivados
--               de su priority y se calculan sus SLAs hacia atrás.
-- ================================================================

-- Mapeo inverso aproximado priority → (impact, urgency).
-- Es una decisión de negocio: tickets viejos con priority='critical'
-- se asumen impact=high + urgency=high, etc.
UPDATE public.tickets SET
  impact  = CASE priority
              WHEN 'critical' THEN 'high'::public.ticket_impact
              WHEN 'high'     THEN 'high'
              WHEN 'medium'   THEN 'medium'
              WHEN 'low'      THEN 'low'
            END,
  urgency = CASE priority
              WHEN 'critical' THEN 'high'::public.ticket_urgency
              WHEN 'high'     THEN 'medium'
              WHEN 'medium'   THEN 'medium'
              WHEN 'low'      THEN 'low'
            END
WHERE impact IS NULL OR urgency IS NULL;

-- Calcular sla_*_due_at para tickets viejos basados en su created_at
UPDATE public.tickets t SET
  sla_response_due_at = t.created_at + (p.response_minutes   || ' minutes')::INTERVAL,
  sla_resolve_due_at  = t.created_at + (p.resolution_minutes || ' minutes')::INTERVAL
FROM public.sla_policies p
WHERE p.priority = t.priority
  AND (t.sla_response_due_at IS NULL OR t.sla_resolve_due_at IS NULL);

-- Backfill first_response_at para tickets ya respondidos:
-- el primer comentario público de un responsable.
UPDATE public.tickets t SET
  first_response_at = sub.first_at
FROM (
  SELECT c.ticket_id, MIN(c.created_at) AS first_at
    FROM public.ticket_comments c
    JOIN public.profiles p ON p.id = c.author_id
   WHERE c.is_internal = FALSE
     AND p.role IN ('admin', 'tecnico', 'senior')
   GROUP BY c.ticket_id
) sub
WHERE sub.ticket_id = t.id
  AND t.first_response_at IS NULL;

-- Marcar breaches en tickets viejos
SELECT public.fn_refresh_sla_breaches();


-- ================================================================
-- 11. NOT NULL final para impact/urgency (ya quedaron poblados)
-- ================================================================

ALTER TABLE public.tickets
  ALTER COLUMN impact  SET NOT NULL,
  ALTER COLUMN urgency SET NOT NULL;
