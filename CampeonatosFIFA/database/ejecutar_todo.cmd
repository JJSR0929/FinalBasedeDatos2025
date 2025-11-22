@echo off
REM =====================================================
REM Script de Instalación Completa - Windows
REM Mundial de Fútbol - PostgreSQL
REM =====================================================

echo.
echo ========================================
echo   Instalacion Base de Datos
echo   Mundial de Futbol - PostgreSQL
echo ========================================
echo.

REM Variables
set DB_USER=postgres
set DB_NAME=campeonatosfifa

REM =====================================================
REM PASO 1: Crear base de datos y tablas
REM =====================================================
echo [PASO 1] Creando base de datos y tablas...
psql -U %DB_USER% -f database\schema_postgresql.sql

if %ERRORLEVEL% NEQ 0 (
    echo ERROR: No se pudo crear la base de datos
    pause
    exit /b 1
)

echo OK: Base de datos y tablas creadas
echo.

REM =====================================================
REM PASO 2: Insertar datos de ejemplo
REM =====================================================
echo [PASO 2] Insertando datos de ejemplo...
psql -U %DB_USER% -d %DB_NAME% -f database\datos_ejemplo_postgresql.sql

if %ERRORLEVEL% NEQ 0 (
    echo ERROR: No se pudieron insertar los datos
    pause
    exit /b 1
)

echo OK: Datos insertados
echo.

REM =====================================================
REM PASO 3: Verificar instalación
REM =====================================================
echo [PASO 3] Verificando instalacion...
psql -U %DB_USER% -d %DB_NAME% -c "SELECT 'Paises' AS Tabla, COUNT(*) AS Total FROM \"Pais\" UNION ALL SELECT 'Campeonatos', COUNT(*) FROM \"Campeonato\" UNION ALL SELECT 'Grupos', COUNT(*) FROM \"Grupo\" UNION ALL SELECT 'Encuentros', COUNT(*) FROM \"Encuentro\";"

echo.

REM =====================================================
REM FINALIZACIÓN
REM =====================================================
echo ========================================
echo   Instalacion Completada!
echo ========================================
echo.
echo Siguiente paso:
echo   1. Configura application.properties
echo   2. Ejecuta: mvn spring-boot:run
echo   3. Prueba: http://localhost:8080/api/campeonatos/listar
echo.
pause
