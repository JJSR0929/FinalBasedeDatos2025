#!/bin/bash

# =====================================================
# Script de Instalación Completa
# Mundial de Fútbol - PostgreSQL
# =====================================================

echo "🚀 Iniciando instalación de la base de datos..."
echo ""

# Colores para output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Variables
DB_USER="postgres"
DB_NAME="campeonatosfifa"

# =====================================================
# PASO 1: Crear base de datos y tablas
# =====================================================
echo -e "${BLUE}📊 PASO 1: Creando base de datos y tablas...${NC}"
psql -U $DB_USER -f database/schema_postgresql.sql

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Base de datos y tablas creadas exitosamente${NC}"
else
    echo -e "${RED}❌ Error al crear la base de datos${NC}"
    exit 1
fi

echo ""

# =====================================================
# PASO 2: Insertar datos de ejemplo
# =====================================================
echo -e "${BLUE}📝 PASO 2: Insertando datos de ejemplo (Mundial Qatar 2022)...${NC}"
psql -U $DB_USER -d $DB_NAME -f database/datos_ejemplo_postgresql.sql

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Datos insertados exitosamente${NC}"
else
    echo -e "${RED}❌ Error al insertar datos${NC}"
    exit 1
fi

echo ""

# =====================================================
# PASO 3: Verificar instalación
# =====================================================
echo -e "${BLUE}🔍 PASO 3: Verificando instalación...${NC}"

# Contar registros
echo "Contando registros..."
psql -U $DB_USER -d $DB_NAME -c "
SELECT 'Países' AS Tabla, COUNT(*) AS Total FROM \"Pais\"
UNION ALL
SELECT 'Campeonatos', COUNT(*) FROM \"Campeonato\"
UNION ALL
SELECT 'Grupos', COUNT(*) FROM \"Grupo\"
UNION ALL
SELECT 'GrupoPais', COUNT(*) FROM \"GrupoPais\"
UNION ALL
SELECT 'Ciudades', COUNT(*) FROM \"Ciudad\"
UNION ALL
SELECT 'Estadios', COUNT(*) FROM \"Estadio\"
UNION ALL
SELECT 'Fases', COUNT(*) FROM \"Fase\"
UNION ALL
SELECT 'Encuentros', COUNT(*) FROM \"Encuentro\";
"

echo ""

# =====================================================
# PASO 4: Probar función de tabla de posiciones
# =====================================================
echo -e "${BLUE}🏆 PASO 4: Probando tabla de posiciones del Grupo A...${NC}"
psql -U $DB_USER -d $DB_NAME -c "SELECT * FROM fobtenertablaposiciones(1);"

echo ""

# =====================================================
# FINALIZACIÓN
# =====================================================
echo -e "${GREEN}✅ ¡Instalación completada exitosamente!${NC}"
echo ""
echo "📋 Resumen:"
echo "  - Base de datos: $DB_NAME"
echo "  - Tablas: 8"
echo "  - Datos: Mundial Qatar 2022"
echo ""
echo "🚀 Siguiente paso:"
echo "  1. Configura application.properties con tu contraseña"
echo "  2. Ejecuta: mvn spring-boot:run"
echo "  3. Prueba: http://localhost:8080/api/campeonatos/listar"
echo ""
