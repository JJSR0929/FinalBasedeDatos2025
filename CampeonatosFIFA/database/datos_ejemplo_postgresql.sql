-- Datos de ejemplo completos para el Mundial Qatar 2022
-- Ejecutar después de schema_postgresql.sql

\c campeonatosfifa;

-- =====================================================
-- 1. PAÍSES
-- =====================================================
INSERT INTO "Pais" ("Pais", "Entidad") VALUES 
('Qatar', 'Federación de Fútbol de Qatar'),
('Ecuador', 'Federación Ecuatoriana de Fútbol'),
('Senegal', 'Federación Senegalesa de Fútbol'),
('Países Bajos', 'Real Asociación Neerlandesa de Fútbol'),
('Inglaterra', 'Asociación de Fútbol de Inglaterra'),
('Irán', 'Federación de Fútbol de Irán'),
('Estados Unidos', 'Federación de Fútbol de Estados Unidos'),
('Gales', 'Asociación de Fútbol de Gales'),
('Argentina', 'Asociación del Fútbol Argentino'),
('Arabia Saudita', 'Federación de Fútbol de Arabia Saudita'),
('México', 'Federación Mexicana de Fútbol'),
('Polonia', 'Asociación Polaca de Fútbol'),
('Francia', 'Federación Francesa de Fútbol'),
('Australia', 'Federación de Fútbol de Australia'),
('Dinamarca', 'Unión Danesa de Fútbol'),
('Túnez', 'Federación Tunecina de Fútbol'),
('España', 'Real Federación Española de Fútbol'),
('Costa Rica', 'Federación Costarricense de Fútbol'),
('Alemania', 'Federación Alemana de Fútbol'),
('Japón', 'Asociación Japonesa de Fútbol'),
('Bélgica', 'Real Asociación Belga de Fútbol'),
('Canadá', 'Asociación Canadiense de Fútbol'),
('Marruecos', 'Real Federación Marroquí de Fútbol'),
('Croacia', 'Federación Croata de Fútbol'),
('Brasil', 'Confederación Brasileña de Fútbol'),
('Serbia', 'Asociación de Fútbol de Serbia'),
('Suiza', 'Asociación Suiza de Fútbol'),
('Camerún', 'Federación Camerunesa de Fútbol'),
('Portugal', 'Federación Portuguesa de Fútbol'),
('Ghana', 'Asociación de Fútbol de Ghana'),
('Uruguay', 'Asociación Uruguaya de Fútbol'),
('Corea del Sur', 'Asociación Coreana de Fútbol');

-- =====================================================
-- 2. CAMPEONATO
-- =====================================================
INSERT INTO "Campeonato" ("Campeonato", "año", "IdPais") VALUES 
('Copa Mundial de la FIFA Qatar 2022', 2022, 1);

-- =====================================================
-- 3. GRUPOS
-- =====================================================
INSERT INTO "Grupo" ("Grupo", "IdCampeonato") VALUES 
('A', 1),
('B', 1),
('C', 1),
('D', 1),
('E', 1),
('F', 1),
('G', 1),
('H', 1);

-- =====================================================
-- 4. GRUPO-PAÍS (Asignación de países a grupos)
-- =====================================================

-- Grupo A
INSERT INTO "GrupoPais" ("IdGrupo", "IdPais") VALUES 
(1, 1),  -- Qatar
(1, 2),  -- Ecuador
(1, 3),  -- Senegal
(1, 4);  -- Países Bajos

-- Grupo B
INSERT INTO "GrupoPais" ("IdGrupo", "IdPais") VALUES 
(2, 5),  -- Inglaterra
(2, 6),  -- Irán
(2, 7),  -- Estados Unidos
(2, 8);  -- Gales

-- Grupo C
INSERT INTO "GrupoPais" ("IdGrupo", "IdPais") VALUES 
(3, 9),  -- Argentina
(3, 10), -- Arabia Saudita
(3, 11), -- México
(3, 12); -- Polonia

-- Grupo D
INSERT INTO "GrupoPais" ("IdGrupo", "IdPais") VALUES 
(4, 13), -- Francia
(4, 14), -- Australia
(4, 15), -- Dinamarca
(4, 16); -- Túnez

-- Grupo E
INSERT INTO "GrupoPais" ("IdGrupo", "IdPais") VALUES 
(5, 17), -- España
(5, 18), -- Costa Rica
(5, 19), -- Alemania
(5, 20); -- Japón

-- Grupo F
INSERT INTO "GrupoPais" ("IdGrupo", "IdPais") VALUES 
(6, 21), -- Bélgica
(6, 22), -- Canadá
(6, 23), -- Marruecos
(6, 24); -- Croacia

-- Grupo G
INSERT INTO "GrupoPais" ("IdGrupo", "IdPais") VALUES 
(7, 25), -- Brasil
(7, 26), -- Serbia
(7, 27), -- Suiza
(7, 28); -- Camerún

-- Grupo H
INSERT INTO "GrupoPais" ("IdGrupo", "IdPais") VALUES 
(8, 29), -- Portugal
(8, 30), -- Ghana
(8, 31), -- Uruguay
(8, 32); -- Corea del Sur

-- =====================================================
-- 5. CIUDADES SEDE (Qatar)
-- =====================================================
INSERT INTO "Ciudad" ("Ciudad", "IdPais") VALUES 
('Doha', 1),
('Al Wakrah', 1),
('Al Rayyan', 1),
('Lusail', 1),
('Al Khor', 1);

-- =====================================================
-- 6. ESTADIOS
-- =====================================================
INSERT INTO "Estadio" ("Estadio", "Capacidad", "IdCiudad") VALUES 
('Estadio Lusail', 80000, 4),
('Estadio Al Bayt', 60000, 5),
('Estadio Internacional Khalifa', 45416, 3),
('Estadio Al Thumama', 40000, 1),
('Estadio Ahmad bin Ali', 40000, 3),
('Estadio Educación', 45350, 3),
('Estadio 974', 40000, 1),
('Estadio Al Janoub', 40000, 2);

-- =====================================================
-- 7. FASES DEL CAMPEONATO
-- =====================================================
INSERT INTO "Fase" ("Fase", "Orden") VALUES 
('Fase de Grupos', 1),
('Octavos de Final', 2),
('Cuartos de Final', 3),
('Semifinales', 4),
('Tercer Lugar', 5),
('Final', 6);

-- =====================================================
-- 8. ENCUENTROS - FASE DE GRUPOS
-- =====================================================

-- Grupo A - Jornada 1
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 1, 1, 2, 0, 2, '2022-11-20 19:00:00', 2),  -- Qatar 0-2 Ecuador
(1, 1, 1, 3, 4, 0, 2, '2022-11-21 19:00:00', 4);  -- Senegal 0-2 Países Bajos

-- Grupo A - Jornada 2
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 1, 1, 3, 1, 3, '2022-11-25 16:00:00', 4),  -- Qatar 1-3 Senegal
(1, 1, 1, 4, 2, 1, 1, '2022-11-25 19:00:00', 3);  -- Países Bajos 1-1 Ecuador

-- Grupo A - Jornada 3
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 1, 4, 1, 2, 0, '2022-11-29 18:00:00', 2),  -- Países Bajos 2-0 Qatar
(1, 1, 1, 2, 3, 1, 2, '2022-11-29 18:00:00', 3);  -- Ecuador 1-2 Senegal

-- Grupo B - Jornada 1
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 2, 5, 6, 6, 2, '2022-11-21 16:00:00', 3),  -- Inglaterra 6-2 Irán
(1, 1, 2, 7, 8, 1, 1, '2022-11-21 22:00:00', 5);  -- Estados Unidos 1-1 Gales

-- Grupo B - Jornada 2
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 2, 8, 6, 0, 2, '2022-11-25 13:00:00', 5),  -- Gales 0-2 Irán
(1, 1, 2, 5, 7, 0, 0, '2022-11-25 22:00:00', 2);  -- Inglaterra 0-0 Estados Unidos

-- Grupo B - Jornada 3
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 2, 6, 7, 0, 1, '2022-11-29 22:00:00', 2),  -- Irán 0-1 Estados Unidos
(1, 1, 2, 8, 5, 0, 3, '2022-11-29 22:00:00', 5);  -- Gales 0-3 Inglaterra

-- Grupo C - Jornada 1
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 3, 9, 10, 1, 2, '2022-11-22 13:00:00', 1),  -- Argentina 1-2 Arabia Saudita
(1, 1, 3, 11, 12, 0, 0, '2022-11-22 19:00:00', 7);  -- México 0-0 Polonia

-- Grupo C - Jornada 2
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 3, 12, 10, 2, 0, '2022-11-26 16:00:00', 6),  -- Polonia 2-0 Arabia Saudita
(1, 1, 3, 9, 11, 2, 0, '2022-11-26 22:00:00', 1);  -- Argentina 2-0 México

-- Grupo C - Jornada 3
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 3, 12, 9, 0, 2, '2022-11-30 22:00:00', 7),  -- Polonia 0-2 Argentina
(1, 1, 3, 10, 11, 1, 2, '2022-11-30 22:00:00', 1);  -- Arabia Saudita 1-2 México

-- Grupo D - Algunos partidos de ejemplo
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 1, 4, 15, 16, 0, 0, '2022-11-22 16:00:00', 6),  -- Dinamarca 0-0 Túnez
(1, 1, 4, 13, 14, 4, 1, '2022-11-22 22:00:00', 2),  -- Francia 4-1 Australia
(1, 1, 4, 16, 14, 0, 1, '2022-11-26 13:00:00', 2),  -- Túnez 0-1 Australia
(1, 1, 4, 13, 15, 2, 1, '2022-11-26 19:00:00', 7);  -- Francia 2-1 Dinamarca

-- =====================================================
-- 9. ENCUENTROS - OCTAVOS DE FINAL (Ejemplos)
-- =====================================================
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 2, NULL, 4, 7, 3, 1, '2022-12-03 18:00:00', 3),  -- Países Bajos 3-1 Estados Unidos
(1, 2, NULL, 9, 14, 2, 1, '2022-12-03 22:00:00', 5),  -- Argentina 2-1 Australia
(1, 2, NULL, 13, 12, 3, 1, '2022-12-04 18:00:00', 2),  -- Francia 3-1 Polonia
(1, 2, NULL, 5, 3, 3, 0, '2022-12-04 22:00:00', 2);  -- Inglaterra 3-0 Senegal

-- =====================================================
-- 10. ENCUENTROS - CUARTOS DE FINAL (Ejemplos)
-- =====================================================
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 3, NULL, 24, 25, 1, 1, '2022-12-09 18:00:00', 6),  -- Croacia 1-1 Brasil (Croacia ganó en penales)
(1, 3, NULL, 4, 9, 2, 2, '2022-12-09 22:00:00', 1);  -- Países Bajos 2-2 Argentina (Argentina ganó en penales)

-- =====================================================
-- 11. ENCUENTROS - SEMIFINALES
-- =====================================================
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 4, NULL, 9, 24, 3, 0, '2022-12-13 22:00:00', 1),  -- Argentina 3-0 Croacia
(1, 4, NULL, 13, 23, 2, 0, '2022-12-14 22:00:00', 2);  -- Francia 2-0 Marruecos

-- =====================================================
-- 12. ENCUENTRO - TERCER LUGAR
-- =====================================================
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 5, NULL, 24, 23, 2, 1, '2022-12-17 18:00:00', 3);  -- Croacia 2-1 Marruecos

-- =====================================================
-- 13. ENCUENTRO - FINAL
-- =====================================================
INSERT INTO "Encuentro" ("IdCampeonato", "IdFase", "IdGrupo", "IdPaisLocal", "IdPaisVisitante", "GolesLocal", "GolesVisitante", "FechaHora", "IdEstadio") VALUES 
(1, 6, NULL, 9, 13, 3, 3, '2022-12-18 18:00:00', 1);  -- Argentina 3-3 Francia (Argentina ganó en penales)

-- =====================================================
-- VERIFICACIÓN DE DATOS
-- =====================================================
SELECT 'Países insertados:' AS "Info", COUNT(*) AS "Total" FROM "Pais";
SELECT 'Campeonatos insertados:' AS "Info", COUNT(*) AS "Total" FROM "Campeonato";
SELECT 'Grupos insertados:' AS "Info", COUNT(*) AS "Total" FROM "Grupo";
SELECT 'Asignaciones Grupo-País:' AS "Info", COUNT(*) AS "Total" FROM "GrupoPais";
SELECT 'Ciudades insertadas:' AS "Info", COUNT(*) AS "Total" FROM "Ciudad";
SELECT 'Estadios insertados:' AS "Info", COUNT(*) AS "Total" FROM "Estadio";
SELECT 'Fases insertadas:' AS "Info", COUNT(*) AS "Total" FROM "Fase";
SELECT 'Encuentros insertados:' AS "Info", COUNT(*) AS "Total" FROM "Encuentro";

-- =====================================================
-- CONSULTAS DE PRUEBA
-- =====================================================

-- Ver tabla de posiciones del Grupo A
SELECT * FROM fobtenertablaposiciones(1);

-- Ver todos los encuentros del Grupo A
SELECT 
    e."Id",
    pl."Pais" AS "Local",
    e."GolesLocal",
    e."GolesVisitante",
    pv."Pais" AS "Visitante",
    e."FechaHora",
    est."Estadio"
FROM "Encuentro" e
INNER JOIN "Pais" pl ON e."IdPaisLocal" = pl."Id"
INNER JOIN "Pais" pv ON e."IdPaisVisitante" = pv."Id"
LEFT JOIN "Estadio" est ON e."IdEstadio" = est."Id"
WHERE e."IdGrupo" = 1
ORDER BY e."FechaHora";

-- Ver encuentros por fase
SELECT 
    f."Fase",
    COUNT(e."Id") AS "Total Encuentros"
FROM "Fase" f
LEFT JOIN "Encuentro" e ON f."Id" = e."IdFase"
GROUP BY f."Fase", f."Orden"
ORDER BY f."Orden";
