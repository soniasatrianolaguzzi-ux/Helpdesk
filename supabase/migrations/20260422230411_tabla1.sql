-- =====================================================
-- Migracion: Crear tabla de productos
-- =====================================================

CREATE TABLE productos (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre TEXT NOT NULL,
  descripcion TEXT,
  precio NUMERIC(10, 2) NOT NULL CHECK (precio >= 0),
  stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
  categoria TEXT,
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  creado_en TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  actualizado_en TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- indice para busquedas rapidas por categoria
CREATE INDEX idx_productos_categoria ON productos(categoria);

-- Habilitar Row Level Security (recomendado en Supabase)
ALTER TABLE productos ENABLE ROW LEVEL SECURITY;

-- Politica para permitir lectura a todos los usuarios autenticados
CREATE POLICY "Lectura publica de productos"
  ON productos
  FOR SELECT
  TO authenticated
  USING (true);