@echo off
echo ========================================
echo   Compilando Mundial Futbol API
echo ========================================
echo.

REM Verificar si Maven esta instalado
where mvn >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Usando Maven instalado en el sistema
    mvn clean install
) else (
    echo Usando Maven Wrapper
    mvnw.cmd clean install
)

echo.
echo ========================================
echo   Compilacion completada
echo ========================================
pause
