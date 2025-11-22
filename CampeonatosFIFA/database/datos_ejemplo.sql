-- Datos de ejemplo para probar la API
USE mundial_futbol;
GO

-- Insertar países
INSERT INTO Pais (Pais, Entidad) VALUES 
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
GO

-- Insertar campeonato (Qatar es el país anfitrión con Id = 1)
INSERT INTO Campeonato (Campeonato, Año, IdPais) VALUES 
('Copa Mundial de la FIFA Qatar 2022', 2022, 1);
GO

-- Insertar grupos del Mundial Qatar 2022
INSERT INTO Grupo (Grupo, IdCampeonato) VALUES 
('A', 1),
('B', 1),
('C', 1),
('D', 1),
('E', 1),
('F', 1),
('G', 1),
('H', 1);
GO

-- Asignar países a grupos
-- Grupo A
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES 
(1, 1),  -- Qatar
(1, 2),  -- Ecuador
(1, 3),  -- Senegal
(1, 4);  -- Países Bajos

-- Grupo B
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES 
(2, 5),  -- Inglaterra
(2, 6),  -- Irán
(2, 7),  -- Estados Unidos
(2, 8);  -- Gales

-- Grupo C
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES 
(3, 9),  -- Argentina
(3, 10), -- Arabia Saudita
(3, 11), -- México
(3, 12); -- Polonia

-- Grupo D
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES 
(4, 13), -- Francia
(4, 14), -- Australia
(4, 15), -- Dinamarca
(4, 16); -- Túnez

-- Grupo E
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES 
(5, 17), -- España
(5, 18), -- Costa Rica
(5, 19), -- Alemania
(5, 20); -- Japón

-- Grupo F
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES 
(6, 21), -- Bélgica
(6, 22), -- Canadá
(6, 23), -- Marruecos
(6, 24); -- Croacia

-- Grupo G
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES 
(7, 25), -- Brasil
(7, 26), -- Serbia
(7, 27), -- Suiza
(7, 28); -- Camerún

-- Grupo H
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES 
(8, 29), -- Portugal
(8, 30), -- Ghana
(8, 31), -- Uruguay
(8, 32); -- Corea del Sur
GO

-- Verificar datos insertados
SELECT 'Países insertados:' AS Info, COUNT(*) AS Total FROM Pais;
SELECT 'Campeonatos insertados:' AS Info, COUNT(*) AS Total FROM Campeonato;
SELECT 'Grupos insertados:' AS Info, COUNT(*) AS Total FROM Grupo;
SELECT 'Asignaciones Grupo-País:' AS Info, COUNT(*) AS Total FROM GrupoPais;
GO
