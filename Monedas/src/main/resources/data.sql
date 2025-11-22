-- Script SQL para datos de prueba (opcional)
-- Este archivo NO se ejecutará automáticamente con SQL Server
-- Se recomienda usar los scripts DDL Monedas.sql y DML Monedas.sql incluidos en la raíz del proyecto

-- Ejemplo de inserción de monedas
INSERT INTO Moneda (Moneda, Sigla, Simbolo, Emisor) 
VALUES ('Dólar Estadounidense', 'USD', '$', 'Reserva Federal de Estados Unidos');

INSERT INTO Moneda (Moneda, Sigla, Simbolo, Emisor) 
VALUES ('Euro', 'EUR', '€', 'Banco Central Europeo');

INSERT INTO Moneda (Moneda, Sigla, Simbolo, Emisor) 
VALUES ('Peso Colombiano', 'COP', '$', 'Banco de la República de Colombia');

-- Ejemplo de inserción de países
INSERT INTO Pais (Pais, CodigoAlfa2, CodigoAlfa3, IdMoneda) 
VALUES ('Estados Unidos', 'US', 'USA', 1);

INSERT INTO Pais (Pais, CodigoAlfa2, CodigoAlfa3, IdMoneda) 
VALUES ('Alemania', 'DE', 'DEU', 2);

INSERT INTO Pais (Pais, CodigoAlfa2, CodigoAlfa3, IdMoneda) 
VALUES ('Colombia', 'CO', 'COL', 3);

-- Ejemplo de inserción de cambios de moneda
INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) 
VALUES (1, '2023-01-15 10:00:00', 4050.50);

INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) 
VALUES (1, '2023-06-20 10:00:00', 3920.00);

INSERT INTO CambioMoneda (IdMoneda, Fecha, Cambio) 
VALUES (1, '2023-12-10 10:00:00', 3850.75);

-- Ejemplo de inserción de usuarios
INSERT INTO Usuario (Usuario, Nombre, Clave, Activo) 
VALUES ('admin', 'Administrador', 'admin123', 1);

INSERT INTO Usuario (Usuario, Nombre, Clave, Activo) 
VALUES ('usuario1', 'Usuario Prueba', 'pass123', 1);
