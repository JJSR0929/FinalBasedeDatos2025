-- Verificar qué tablas existen en la base de datos
\c campeonatosfifa

-- Ver todas las tablas
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Ver datos en las tablas (con comillas)
SELECT COUNT(*) as total FROM "Pais";
SELECT COUNT(*) as total FROM "Campeonato";
SELECT COUNT(*) as total FROM "Grupo";

-- Ver datos en las tablas (sin comillas - como las crea Hibernate)
SELECT COUNT(*) as total FROM pais;
SELECT COUNT(*) as total FROM campeonato;
SELECT COUNT(*) as total FROM grupo;
