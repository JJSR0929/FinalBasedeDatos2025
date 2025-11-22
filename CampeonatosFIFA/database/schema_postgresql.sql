-- =====================================================
-- Script de Creación de Base de Datos
-- Mundial de Fútbol - PostgreSQL
-- =====================================================

-- Crear la base de datos
CREATE DATABASE campeonatosfifa;

-- Conectarse a la base de datos
\c campeonatosfifa;

-- =====================================================
-- TABLA 1: PAIS
-- =====================================================
CREATE TABLE "Pais" (
    "Id" SERIAL PRIMARY KEY,
    "Pais" VARCHAR(100) NOT NULL UNIQUE,
    "Entidad" VARCHAR(200)
);

COMMENT ON TABLE "Pais" IS 'Países participantes en el campeonato';
COMMENT ON COLUMN "Pais"."Pais" IS 'Nombre del país';
COMMENT ON COLUMN "Pais"."Entidad" IS 'Federación de fútbol del país';

-- =====================================================
-- TABLA 2: CAMPEONATO
-- =====================================================
CREATE TABLE "Campeonato" (
    "Id" SERIAL PRIMARY KEY,
    "Campeonato" VARCHAR(100) NOT NULL UNIQUE,
    "año" INTEGER NOT NULL,
    "IdPais" INTEGER,
    FOREIGN KEY ("IdPais") REFERENCES "Pais"("Id") ON DELETE SET NULL
);

COMMENT ON TABLE "Campeonato" IS 'Campeonatos mundiales (ej: Qatar 2022)';
COMMENT ON COLUMN "Campeonato"."IdPais" IS 'País anfitrión del campeonato';

-- =====================================================
-- TABLA 3: GRUPO
-- =====================================================
CREATE TABLE "Grupo" (
    "Id" SERIAL PRIMARY KEY,
    "Grupo" VARCHAR(50) NOT NULL,
    "IdCampeonato" INTEGER NOT NULL,
    FOREIGN KEY ("IdCampeonato") REFERENCES "Campeonato"("Id") ON DELETE CASCADE
);

COMMENT ON TABLE "Grupo" IS 'Grupos de la fase de grupos (A, B, C, etc.)';

-- =====================================================
-- TABLA 4: GRUPOPAIS (Relación Muchos a Muchos)
-- =====================================================
CREATE TABLE "GrupoPais" (
    "IdGrupo" INTEGER NOT NULL,
    "IdPais" INTEGER NOT NULL,
    PRIMARY KEY ("IdGrupo", "IdPais"),
    FOREIGN KEY ("IdGrupo") REFERENCES "Grupo"("Id") ON DELETE CASCADE,
    FOREIGN KEY ("IdPais") REFERENCES "Pais"("Id") ON DELETE CASCADE
);

COMMENT ON TABLE "GrupoPais" IS 'Asignación de países a grupos';

-- =====================================================
-- TABLA 5: CIUDAD
-- =====================================================
CREATE TABLE "Ciudad" (
    "Id" SERIAL PRIMARY KEY,
    "Ciudad" VARCHAR(100) NOT NULL,
    "IdPais" INTEGER NOT NULL,
    FOREIGN KEY ("IdPais") REFERENCES "Pais"("Id") ON DELETE CASCADE
);

COMMENT ON TABLE "Ciudad" IS 'Ciudades sede del campeonato';

-- =====================================================
-- TABLA 6: ESTADIO
-- =====================================================
CREATE TABLE "Estadio" (
    "Id" SERIAL PRIMARY KEY,
    "Estadio" VARCHAR(100) NOT NULL,
    "Capacidad" INTEGER,
    "IdCiudad" INTEGER NOT NULL,
    FOREIGN KEY ("IdCiudad") REFERENCES "Ciudad"("Id") ON DELETE CASCADE
);

COMMENT ON TABLE "Estadio" IS 'Estadios donde se juegan los partidos';
COMMENT ON COLUMN "Estadio"."Capacidad" IS 'Capacidad de espectadores';

-- =====================================================
-- TABLA 7: FASE
-- =====================================================
CREATE TABLE "Fase" (
    "Id" SERIAL PRIMARY KEY,
    "Fase" VARCHAR(50) NOT NULL,
    "Orden" INTEGER
);

COMMENT ON TABLE "Fase" IS 'Fases del campeonato (Grupos, Octavos, Cuartos, etc.)';
COMMENT ON COLUMN "Fase"."Orden" IS 'Orden de la fase en el torneo';

-- =====================================================
-- TABLA 8: ENCUENTRO
-- =====================================================
CREATE TABLE "Encuentro" (
    "Id" SERIAL PRIMARY KEY,
    "IdCampeonato" INTEGER NOT NULL,
    "IdFase" INTEGER NOT NULL,
    "IdGrupo" INTEGER,
    "IdPaisLocal" INTEGER NOT NULL,
    "IdPaisVisitante" INTEGER NOT NULL,
    "GolesLocal" INTEGER,
    "GolesVisitante" INTEGER,
    "FechaHora" TIMESTAMP,
    "IdEstadio" INTEGER,
    FOREIGN KEY ("IdCampeonato") REFERENCES "Campeonato"("Id") ON DELETE CASCADE,
    FOREIGN KEY ("IdFase") REFERENCES "Fase"("Id") ON DELETE CASCADE,
    FOREIGN KEY ("IdGrupo") REFERENCES "Grupo"("Id") ON DELETE SET NULL,
    FOREIGN KEY ("IdPaisLocal") REFERENCES "Pais"("Id") ON DELETE CASCADE,
    FOREIGN KEY ("IdPaisVisitante") REFERENCES "Pais"("Id") ON DELETE CASCADE,
    FOREIGN KEY ("IdEstadio") REFERENCES "Estadio"("Id") ON DELETE SET NULL,
    CONSTRAINT "chk_paises_diferentes" CHECK ("IdPaisLocal" != "IdPaisVisitante")
);

COMMENT ON TABLE "Encuentro" IS 'Partidos entre dos selecciones';
COMMENT ON COLUMN "Encuentro"."IdGrupo" IS 'Grupo al que pertenece (NULL para fases eliminatorias)';
COMMENT ON COLUMN "Encuentro"."GolesLocal" IS 'Goles del equipo local (NULL si no se ha jugado)';
COMMENT ON COLUMN "Encuentro"."GolesVisitante" IS 'Goles del equipo visitante (NULL si no se ha jugado)';

-- =====================================================
-- ÍNDICES PARA MEJORAR RENDIMIENTO
-- =====================================================

-- Índices en Campeonato
CREATE INDEX "idx_campeonato_pais" ON "Campeonato"("IdPais");
CREATE INDEX "idx_campeonato_año" ON "Campeonato"("año");

-- Índices en Grupo
CREATE INDEX "idx_grupo_campeonato" ON "Grupo"("IdCampeonato");

-- Índices en GrupoPais
CREATE INDEX "idx_grupopais_grupo" ON "GrupoPais"("IdGrupo");
CREATE INDEX "idx_grupopais_pais" ON "GrupoPais"("IdPais");

-- Índices en Ciudad
CREATE INDEX "idx_ciudad_pais" ON "Ciudad"("IdPais");

-- Índices en Estadio
CREATE INDEX "idx_estadio_ciudad" ON "Estadio"("IdCiudad");

-- Índices en Encuentro
CREATE INDEX "idx_encuentro_campeonato" ON "Encuentro"("IdCampeonato");
CREATE INDEX "idx_encuentro_fase" ON "Encuentro"("IdFase");
CREATE INDEX "idx_encuentro_grupo" ON "Encuentro"("IdGrupo");
CREATE INDEX "idx_encuentro_paislocal" ON "Encuentro"("IdPaisLocal");
CREATE INDEX "idx_encuentro_paisvisitante" ON "Encuentro"("IdPaisVisitante");
CREATE INDEX "idx_encuentro_estadio" ON "Encuentro"("IdEstadio");
CREATE INDEX "idx_encuentro_fechahora" ON "Encuentro"("FechaHora");

-- =====================================================
-- FUNCIÓN: OBTENER TABLA DE POSICIONES
-- =====================================================
CREATE OR REPLACE FUNCTION fobtenertablaposiciones(idgrupotabla INTEGER)
RETURNS TABLE (
    "Id" INTEGER,
    "Pais" VARCHAR,
    "PJ" INTEGER,
    "PG" INTEGER,
    "PE" INTEGER,
    "PP" INTEGER,
    "GF" INTEGER,
    "GC" INTEGER,
    "Puntos" INTEGER
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        ROW_NUMBER() OVER (ORDER BY 
            (COALESCE(stats."PG", 0) * 3 + COALESCE(stats."PE", 0)) DESC, 
            (COALESCE(stats."GF", 0) - COALESCE(stats."GC", 0)) DESC,
            COALESCE(stats."GF", 0) DESC
        )::INTEGER AS "Id",
        p."Pais"::VARCHAR AS "Pais",
        COALESCE(stats."PJ", 0)::INTEGER AS "PJ",
        COALESCE(stats."PG", 0)::INTEGER AS "PG",
        COALESCE(stats."PE", 0)::INTEGER AS "PE",
        COALESCE(stats."PP", 0)::INTEGER AS "PP",
        COALESCE(stats."GF", 0)::INTEGER AS "GF",
        COALESCE(stats."GC", 0)::INTEGER AS "GC",
        (COALESCE(stats."PG", 0) * 3 + COALESCE(stats."PE", 0))::INTEGER AS "Puntos"
    FROM "Pais" p
    INNER JOIN "GrupoPais" gp ON p."Id" = gp."IdPais"
    LEFT JOIN (
        -- Calcular estadísticas basadas en los encuentros
        SELECT 
            pais_id AS "IdPais",
            COUNT(*)::INTEGER AS "PJ",
            SUM(CASE WHEN ganado = 1 THEN 1 ELSE 0 END)::INTEGER AS "PG",
            SUM(CASE WHEN empate = 1 THEN 1 ELSE 0 END)::INTEGER AS "PE",
            SUM(CASE WHEN perdido = 1 THEN 1 ELSE 0 END)::INTEGER AS "PP",
            SUM(goles_favor)::INTEGER AS "GF",
            SUM(goles_contra)::INTEGER AS "GC"
        FROM (
            -- Partidos como local
            SELECT 
                e."IdPaisLocal" AS pais_id,
                e."GolesLocal" AS goles_favor,
                e."GolesVisitante" AS goles_contra,
                CASE WHEN e."GolesLocal" > e."GolesVisitante" THEN 1 ELSE 0 END AS ganado,
                CASE WHEN e."GolesLocal" = e."GolesVisitante" THEN 1 ELSE 0 END AS empate,
                CASE WHEN e."GolesLocal" < e."GolesVisitante" THEN 1 ELSE 0 END AS perdido
            FROM "Encuentro" e
            WHERE e."IdGrupo" = idgrupotabla 
              AND e."GolesLocal" IS NOT NULL 
              AND e."GolesVisitante" IS NOT NULL
            
            UNION ALL
            
            -- Partidos como visitante
            SELECT 
                e."IdPaisVisitante" AS pais_id,
                e."GolesVisitante" AS goles_favor,
                e."GolesLocal" AS goles_contra,
                CASE WHEN e."GolesVisitante" > e."GolesLocal" THEN 1 ELSE 0 END AS ganado,
                CASE WHEN e."GolesVisitante" = e."GolesLocal" THEN 1 ELSE 0 END AS empate,
                CASE WHEN e."GolesVisitante" < e."GolesLocal" THEN 1 ELSE 0 END AS perdido
            FROM "Encuentro" e
            WHERE e."IdGrupo" = idgrupotabla 
              AND e."GolesLocal" IS NOT NULL 
              AND e."GolesVisitante" IS NOT NULL
        ) AS partidos
        GROUP BY pais_id
    ) AS stats ON p."Id" = stats."IdPais"
    WHERE gp."IdGrupo" = idgrupotabla;
END;
$$ LANGUAGE plpgsql;

COMMENT ON FUNCTION fobtenertablaposiciones IS 'Calcula la tabla de posiciones de un grupo basándose en los encuentros jugados';

-- =====================================================
-- VISTAS ÚTILES
-- =====================================================

-- Vista: Encuentros con nombres legibles
CREATE OR REPLACE VIEW "vw_Encuentros" AS
SELECT 
    e."Id",
    c."Campeonato",
    f."Fase",
    g."Grupo",
    pl."Pais" AS "PaisLocal",
    e."GolesLocal",
    e."GolesVisitante",
    pv."Pais" AS "PaisVisitante",
    e."FechaHora",
    est."Estadio",
    ciu."Ciudad"
FROM "Encuentro" e
INNER JOIN "Campeonato" c ON e."IdCampeonato" = c."Id"
INNER JOIN "Fase" f ON e."IdFase" = f."Id"
LEFT JOIN "Grupo" g ON e."IdGrupo" = g."Id"
INNER JOIN "Pais" pl ON e."IdPaisLocal" = pl."Id"
INNER JOIN "Pais" pv ON e."IdPaisVisitante" = pv."Id"
LEFT JOIN "Estadio" est ON e."IdEstadio" = est."Id"
LEFT JOIN "Ciudad" ciu ON est."IdCiudad" = ciu."Id";

COMMENT ON VIEW "vw_Encuentros" IS 'Vista con información completa de los encuentros';

-- Vista: Resumen de grupos
CREATE OR REPLACE VIEW "vw_GruposResumen" AS
SELECT 
    g."Id",
    g."Grupo",
    c."Campeonato",
    COUNT(gp."IdPais") AS "TotalPaises",
    COUNT(e."Id") AS "TotalEncuentros"
FROM "Grupo" g
INNER JOIN "Campeonato" c ON g."IdCampeonato" = c."Id"
LEFT JOIN "GrupoPais" gp ON g."Id" = gp."IdGrupo"
LEFT JOIN "Encuentro" e ON g."Id" = e."IdGrupo"
GROUP BY g."Id", g."Grupo", c."Campeonato";

COMMENT ON VIEW "vw_GruposResumen" IS 'Resumen de grupos con cantidad de países y encuentros';

-- =====================================================
-- DATOS INICIALES (OPCIONAL)
-- =====================================================

-- Puedes descomentar esto si quieres insertar fases por defecto
/*
INSERT INTO "Fase" ("Fase", "Orden") VALUES 
('Fase de Grupos', 1),
('Octavos de Final', 2),
('Cuartos de Final', 3),
('Semifinales', 4),
('Tercer Lugar', 5),
('Final', 6);
*/

-- =====================================================
-- VERIFICACIÓN DE TABLAS CREADAS
-- =====================================================
SELECT 
    table_name AS "Tabla",
    (SELECT COUNT(*) FROM information_schema.columns WHERE table_name = t.table_name) AS "Columnas"
FROM information_schema.tables t
WHERE table_schema = 'public' 
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- =====================================================
-- SCRIPT COMPLETADO
-- =====================================================
\echo '✅ Base de datos creada exitosamente'
\echo '✅ 8 tablas creadas: Pais, Campeonato, Grupo, GrupoPais, Ciudad, Estadio, Fase, Encuentro'
\echo '✅ Función fobtenertablaposiciones creada'
\echo '✅ Vistas creadas: vw_Encuentros, vw_GruposResumen'
\echo '✅ Índices creados para mejorar rendimiento'
\echo ''
\echo '📋 Siguiente paso: Ejecutar datos_ejemplo_postgresql.sql'
