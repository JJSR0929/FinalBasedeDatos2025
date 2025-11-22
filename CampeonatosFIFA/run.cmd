@echo off
echo ========================================
echo   Mundial Futbol API - Spring Boot
echo ========================================
echo.
echo Iniciando la aplicacion...
echo.

REM Verificar si Maven esta instalado
where mvn >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Usando Maven instalado en el sistema
    mvn spring-boot:run
) else (
    echo Usando Maven Wrapper
    mvnw.cmd spring-boot:run
)

pause
