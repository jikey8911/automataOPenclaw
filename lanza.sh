#!/bin/bash

# --- VARIABLES ---
MODELO="gemma4" 
URL_OLLAMA="http://163.192.114.190:11435"
IMAGEN="openclaw_preservado:v1"
CONTENEDOR="openclaw_instance"

echo "⚙️ Iniciando OpenClaw en modo foreground para Docker..."

# 1. Limpieza
docker stop $CONTENEDOR 2>/dev/null
docker rm $CONTENEDOR 2>/dev/null

# 2. Lanzamiento con el comando corregido para contenedores
docker run -d \
  --name $CONTENEDOR \
  --network host \
  --restart always \
  -v $(pwd):/app \
  -v ~/.openclaw:/root/.openclaw \
  -e MODEL=$MODELO \
  -e OLLAMA_URL=$URL_OLLAMA \
  -e OPENCLAW_GATEWAY_PORT=10424 \
  -e OPENCLAW_GATEWAY_HOST=0.0.0.0 \
  $IMAGEN \
  openclaw onboard --no-install-daemon  # <--- CAMBIO CLAVE AQUÍ

echo "----------------------------------------------------------"
echo "✅ Comando enviado. Verificando logs..."
sleep 3
docker logs $CONTENEDOR
echo "----------------------------------------------------------"
