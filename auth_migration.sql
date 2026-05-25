-- ============================================================
--  MIGRACIÓN: Agregar columnas de recuperación de contraseña
--  Ejecutar DESPUÉS de crear el esquema principal
--  (moda_magica_schema.sql)
-- ============================================================

-- Columnas para el flujo de recuperación de contraseña
ALTER TABLE usuario
  ADD COLUMN IF NOT EXISTS reset_token        VARCHAR(10),
  ADD COLUMN IF NOT EXISTS reset_token_expira TIMESTAMP;

-- Índice para acelerar la búsqueda por token
CREATE INDEX IF NOT EXISTS idx_usuario_reset_token
  ON usuario (reset_token)
  WHERE reset_token IS NOT NULL;

-- ============================================================
--  NOTA: Las contraseñas en la tabla de ejemplo (moda_magica_schema.sql)
--  son strings planos. Para que el login funcione con bcrypt,
--  debes hashear las contraseñas de los usuarios de prueba.
--
--  Ejemplo — ejecuta esto en psql para crear un usuario de prueba:
--
--  UPDATE usuario
--    SET contrasena = '$2b$10$nYt7N3n3vJ3e9V8/ZqP7vOq.BNJP5kBJLf3F3A7h.ZXTQ8u3uI6y6'
--  WHERE correo = 'carlos.gomez@mail.com';
--
--  La contraseña del hash de arriba es: Admin1234!
--
--  Para generar tu propio hash usa Node.js:
--    node -e "const b=require('bcrypt'); b.hash('TuPassword1!',10).then(console.log)"
-- ============================================================
