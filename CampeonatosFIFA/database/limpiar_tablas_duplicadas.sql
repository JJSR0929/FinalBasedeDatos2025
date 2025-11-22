-- Conectar a la base de datos
\c campeonatosfifa

-- Eliminar tablas en minúsculas (creadas por Hibernate)
DROP TABLE IF EXISTS tablaposicionesdto CASCADE;
DROP TABLE IF EXISTS encuentro CASCADE;
DROP TABLE IF EXISTS grupopais CASCADE;
DROP TABLE IF EXISTS estadio CASCADE;
DROP TABLE IF EXISTS ciudad CASCADE;
DROP TABLE IF EXISTS grupo CASCADE;
DROP TABLE IF EXISTS campeonato CASCADE;
DROP TABLE IF EXISTS fase CASCADE;
DROP TABLE IF EXISTS pais CASCADE;

-- Verificar que solo queden las tablas con mayúsculas
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Verificar datos
SELECT 'Pais' as tabla, COUNT(*) as registros FROM "Pais"
UNION ALL
SELECT 'Campeonato', COUNT(*) FROM "Campeonato"
UNION ALL
SELECT 'Grupo', COUNT(*) FROM "Grupo"
UNION ALL
SELECT 'GrupoPais', COUNT(*) FROM "GrupoPais"
UNION ALL
SELECT 'Ciudad', COUNT(*) FROM "Ciudad"
UNION ALL
SELECT 'Estadio', COUNT(*) FROM "Estadio"
UNION ALL
SELECT 'Fase', COUNT(*) FROM "Fase"
UNION ALL
SELECT 'Encuentro', COUNT(*) FROM "Encuentro";
