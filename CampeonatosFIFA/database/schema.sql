-- Script para crear la base de datos en SQL Server
-- Ejecutar este script en SQL Server Management Studio

-- Crear la base de datos
CREATE DATABASE mundial_futbol;
GO

USE mundial_futbol;
GO

-- Tabla Pais
CREATE TABLE Pais (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Pais NVARCHAR(100) NOT NULL UNIQUE,
    Entidad NVARCHAR(100)
);
GO

-- Tabla Campeonato
CREATE TABLE Campeonato (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Campeonato NVARCHAR(100) NOT NULL UNIQUE,
    Año INT NOT NULL,
    IdPais INT,
    FOREIGN KEY (IdPais) REFERENCES Pais(Id)
);
GO

-- Tabla Grupo
CREATE TABLE Grupo (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Grupo NVARCHAR(50) NOT NULL,
    IdCampeonato INT NOT NULL,
    FOREIGN KEY (IdCampeonato) REFERENCES Campeonato(Id)
);
GO

-- Tabla GrupoPais (relación muchos a muchos)
CREATE TABLE GrupoPais (
    IdGrupo INT NOT NULL,
    IdPais INT NOT NULL,
    PRIMARY KEY (IdGrupo, IdPais),
    FOREIGN KEY (IdGrupo) REFERENCES Grupo(Id),
    FOREIGN KEY (IdPais) REFERENCES Pais(Id)
);
GO

-- Función para obtener la tabla de posiciones
-- NOTA: Esta es una función de ejemplo. Necesitarás adaptarla según tu lógica de partidos
CREATE FUNCTION dbo.fObtenerTablaPosiciones(@idGrupoTabla INT)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        ROW_NUMBER() OVER (ORDER BY 
            (COALESCE(PG, 0) * 3 + COALESCE(PE, 0)) DESC, 
            (COALESCE(GF, 0) - COALESCE(GC, 0)) DESC
        ) AS Id,
        P.Pais AS Pais,
        COALESCE(PJ, 0) AS PJ,
        COALESCE(PG, 0) AS PG,
        COALESCE(PE, 0) AS PE,
        COALESCE(PP, 0) AS PP,
        COALESCE(GF, 0) AS GF,
        COALESCE(GC, 0) AS GC,
        (COALESCE(PG, 0) * 3 + COALESCE(PE, 0)) AS Puntos
    FROM Pais P
    INNER JOIN GrupoPais GP ON P.Id = GP.IdPais
    LEFT JOIN (
        -- Aquí deberías tener una tabla de Partidos para calcular las estadísticas reales
        -- Por ahora retorna valores en 0 para cada país del grupo
        SELECT 
            GP2.IdPais,
            0 AS PJ,
            0 AS PG,
            0 AS PE,
            0 AS PP,
            0 AS GF,
            0 AS GC
        FROM GrupoPais GP2
        WHERE GP2.IdGrupo = @idGrupoTabla
    ) AS Stats ON P.Id = Stats.IdPais
    WHERE GP.IdGrupo = @idGrupoTabla
);
GO
