@echo off
echo ========================================
echo   Ejecutando API de Monedas
echo ========================================
echo.

REM Verificar si existe Maven
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven no esta instalado o no esta en el PATH
    echo Por favor instala Maven desde: https://maven.apache.org/download.cgi
    pause
    exit /b 1
)

REM Verificar si existe Java
where java >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java no esta instalado o no esta en el PATH
    echo Por favor instala Java 17 o superior
    pause
    exit /b 1
)

echo Verificando versiones...
echo.
java -version
echo.
mvn -version
echo.

echo Compilando el proyecto...
call mvn clean compile
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Fallo la compilacion
    pause
    exit /b 1
)

echo.
echo ========================================
echo   Iniciando Spring Boot...
echo ========================================
echo.
echo La aplicacion estara disponible en:
echo http://localhost:8080
echo.
echo Presiona Ctrl+C para detener
echo.

call mvn spring-boot:run

pause
