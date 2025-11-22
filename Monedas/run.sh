#!/bin/bash

echo "========================================"
echo "  Ejecutando API de Monedas"
echo "========================================"
echo ""

# Verificar si existe Maven
if ! command -v mvn &> /dev/null; then
    echo "ERROR: Maven no está instalado o no está en el PATH"
    echo "Por favor instala Maven desde: https://maven.apache.org/download.cgi"
    exit 1
fi

# Verificar si existe Java
if ! command -v java &> /dev/null; then
    echo "ERROR: Java no está instalado o no está en el PATH"
    echo "Por favor instala Java 17 o superior"
    exit 1
fi

echo "Verificando versiones..."
echo ""
java -version
echo ""
mvn -version
echo ""

echo "Compilando el proyecto..."
mvn clean compile
if [ $? -ne 0 ]; then
    echo "ERROR: Falló la compilación"
    exit 1
fi

echo ""
echo "========================================"
echo "  Iniciando Spring Boot..."
echo "========================================"
echo ""
echo "La aplicación estará disponible en:"
echo "http://localhost:8080"
echo ""
echo "Presiona Ctrl+C para detener"
echo ""

mvn spring-boot:run
