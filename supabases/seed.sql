-- ================================================================
--  HELP DESK — Seed Data
--  Ejecutar DESPUÉS de schema.sql
--  Pegar en: Supabase Dashboard > SQL Editor > New Query
-- ================================================================


-- ================================================================
--  CATEGORÍAS (Sub-áreas)
-- ================================================================

INSERT INTO public.categories (name, area, sort_order) VALUES
  -- ── Infraestructura ───────────────────────────────────────────
  ('Equipo de Computo',               'infraestructura',  1),
  ('Celulares',                       'infraestructura',  2),
  ('Impresoras',                      'infraestructura',  3),
  ('Internet',                        'infraestructura',  4),
  ('CCTV',                            'infraestructura',  5),
  ('Equipo de Reconocimiento Facial', 'infraestructura',  6),
  ('Red Obra',                        'infraestructura',  7),
  ('Red Comercial',                   'infraestructura',  8),
  ('Red Urba',                        'infraestructura',  9),
  ('Red Proyectos',                   'infraestructura', 10),
  ('Red Almacen',                     'infraestructura', 11),
  ('Red Rekognition',                 'infraestructura', 12),
  ('Red Central',                     'infraestructura', 13),
  -- ── Desarrollo ────────────────────────────────────────────────
  ('ERP Encontrol',                   'desarrollo',  1),
  ('CRM Ventas Anterior',             'desarrollo',  2),
  ('ASPEL Intermarket',               'desarrollo',  3),
  ('CRM RH',                          'desarrollo',  4),
  ('CRM RH Administrativo',           'desarrollo',  5),
  ('Nomina Plus',                     'desarrollo',  6),
  ('BI',                              'desarrollo',  7)
ON CONFLICT (name) DO NOTHING;


-- ================================================================
--  USUARIOS ADMINISTRADORES / SOPORTE TÉCNICO
--
--  INSTRUCCIONES:
--  1. Crear cada usuario desde Supabase Dashboard > Authentication
--     > Users > Invite user  (o usar supabase.auth.admin.createUser)
--  2. Copiar el UUID generado y reemplazar el placeholder abajo
--  3. Ejecutar el INSERT de profiles correspondiente
--
--  Alternativamente, si el usuario se registra desde la app con
--  role='admin' en options.data, el trigger handle_new_user()
--  lo inserta automáticamente en profiles.
-- ================================================================

/*
  Equipo de soporte técnico — insertar manualmente tras crear en Auth:

  INSERT INTO public.profiles (id, name, email, role, is_active) VALUES
    ('<uuid-1>', 'Maria Antonieta Cavazos Rodriguez',  'mcavazos@empresa.com',    'admin', TRUE),
    ('<uuid-2>', 'Brayan Guadalupe Zul Davila',         'bzul@empresa.com',        'admin', TRUE),
    ('<uuid-3>', 'Humberto Alejandro Muñoz Peña',       'hmunoz@empresa.com',      'admin', TRUE),
    ('<uuid-4>', 'Yasser Miguel Perez Palacio',         'yperez@empresa.com',      'admin', TRUE),
    ('<uuid-5>', 'Ruben Rodriguez Arguijo',              'rrodriguez@empresa.com',  'admin', TRUE),
    ('<uuid-6>', 'Kevin Alejandro Hernandez Campillo',  'khernandez@empresa.com',  'admin', TRUE),
    ('<uuid-7>', 'Sonia Teresa Satriano Laguzzi',       'ssatriano@empresa.com',   'admin', TRUE),
    ('<uuid-8>', 'Moises Velazquez Perez',               'mvelazquez@empresa.com',  'admin', TRUE),
    ('<uuid-9>', 'Max Alexander de Luna Flores',         'mdeluna@empresa.com',     'admin', TRUE),
    ('<uuid-10>','Pedro Humberto Zuñiga Candelaria',    'pzuniga@empresa.com',     'admin', TRUE);
*/


-- ================================================================
--  TICKETS DE EJEMPLO
--  Solo para entornos de desarrollo/demo.
--  Requiere que existan los perfiles correspondientes.
-- ================================================================

/*
  Reemplaza los UUIDs con los reales de tu entorno:

  -- Ticket 1: abierto, alta prioridad
  INSERT INTO public.tickets
    (subject, description, status, priority, area, category_id,
     requester_id, requester_name, requester_email, requester_phone, assigned_to)
  SELECT
    'Excel no abre archivos .xlsx',
    'Al intentar abrir archivos Excel recibo el error "El formato del archivo no es válido".',
    'open', 'high', 'desarrollo',
    (SELECT id FROM public.categories WHERE name = 'ERP Encontrol'),
    '<uuid-usuario>',
    'María López', 'mlopez@empresa.com', 'Ext. 201',
    (SELECT id FROM public.profiles WHERE name = 'Pedro Humberto Zuñiga Candelaria');

  -- Ticket 2: en progreso, crítico
  INSERT INTO public.tickets
    (subject, description, status, priority, area, category_id,
     requester_id, requester_name, requester_email, assigned_to)
  SELECT
    'Sin acceso a internet desde la mañana',
    'Desde las 8 am no tengo conexión a internet. El piso 3 completo está afectado.',
    'in-progress', 'critical', 'infraestructura',
    (SELECT id FROM public.categories WHERE name = 'Internet'),
    '<uuid-usuario>',
    'Carlos Ruiz', 'cruiz@empresa.com',
    (SELECT id FROM public.profiles WHERE name = 'Humberto Alejandro Muñoz Peña');

  -- Ticket 3: resuelto
  INSERT INTO public.tickets
    (subject, description, status, priority, area, category_id,
     requester_id, requester_name, requester_email, assigned_to,
     resolved_at)
  SELECT
    'Olvidé contraseña del sistema de nómina',
    'No recuerdo la contraseña y el enlace de recuperación no llega a mi correo.',
    'resolved', 'medium', 'desarrollo',
    (SELECT id FROM public.categories WHERE name = 'Nomina Plus'),
    '<uuid-usuario>',
    'Ana Torres', 'atorres@empresa.com',
    (SELECT id FROM public.profiles WHERE name = 'Sonia Teresa Satriano Laguzzi'),
    NOW() - INTERVAL '2 hours';
*/


-- ================================================================
--  VERIFICACIÓN — Ejecutar para confirmar que todo está correcto
-- ================================================================

-- Listar tablas creadas
SELECT table_name
FROM   information_schema.tables
WHERE  table_schema = 'public'
  AND  table_type   = 'BASE TABLE'
ORDER  BY table_name;

-- Listar enums creados
SELECT typname AS enum_name,
       string_agg(enumlabel, ', ' ORDER BY enumsortorder) AS values
FROM   pg_type t
JOIN   pg_enum e ON e.enumtypid = t.oid
WHERE  t.typnamespace = (SELECT oid FROM pg_namespace WHERE nspname = 'public')
GROUP  BY typname;

-- Listar categorías insertadas
SELECT area, name, sort_order
FROM   public.categories
ORDER  BY area, sort_order;

-- Listar políticas RLS
SELECT tablename, policyname, cmd, roles
FROM   pg_policies
WHERE  schemaname = 'public'
ORDER  BY tablename, policyname;
