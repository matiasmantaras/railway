#!/bin/bash
# ========================================
# SCRIPT DE INICIO PARA RAILWAY
# ========================================

echo "========================================="
echo "INICIANDO SYMMETRICDS EN RAILWAY"
echo "========================================="

# Verificar variables de entorno requeridas
if [ -z "$SUPABASE_HOST" ] || [ -z "$SUPABASE_USER" ] || [ -z "$SUPABASE_PASSWORD" ]; then
    echo "ERROR: Variables de entorno de Supabase no configuradas"
    echo "Requiere: SUPABASE_HOST, SUPABASE_USER, SUPABASE_PASSWORD"
    exit 1
fi

# Usar el puerto asignado por Railway
export PORT=${PORT:-31415}

echo "Configuración:"
echo "- Puerto: $PORT"
echo "- Host Supabase: $SUPABASE_HOST"
echo "- Usuario Supabase: $SUPABASE_USER"
echo "- Base de datos: ${SUPABASE_DB:-postgres}"

# Crear directorios necesarios
mkdir -p engines/supabase-server
mkdir -p logs

# Ejecutar setup inicial si es la primera vez
if [ ! -f "engines/supabase-server/.initialized" ]; then
    echo "Ejecutando setup inicial..."
    ./bin/sym --engine supabase-server --properties conf/symmetric-server.properties --create-triggers
    touch engines/supabase-server/.initialized
fi

echo "Iniciando servidor SymmetricDS..."

# Iniciar SymmetricDS
exec ./bin/sym --engine supabase-server \
    --properties conf/symmetric-server.properties \
    --port $PORT
