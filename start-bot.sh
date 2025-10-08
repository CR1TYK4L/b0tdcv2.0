#!/bin/bash
# Script para iniciar el Bot de Discord

set -e  # Exit on error

echo "🤖 Iniciando Bot de Discord..."
echo "📋 Archivos de datos:"
echo "   ✓ data.json - Puntos y niveles"
echo "   ✓ claims.json - Claims diarios"
echo "   ✓ horasOnline.json - Tracking DayZ"
echo "   ✓ config.json - Configuración (Rol VIP)"
echo ""
echo "🔌 Puerto HTTP: 8080"
echo "🔑 TOKEN: Configurado desde Secrets"
echo ""

# Verificar que el TOKEN esté configurado
if [ -z "$TOKEN" ]; then
  echo "❌ ERROR: TOKEN no configurado en Secrets"
  echo "Por favor añade el token de Discord en Secrets como TOKEN"
  exit 1
fi

node index.js
