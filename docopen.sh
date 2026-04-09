#!/bin/bash

# --- VARIABLES ---
MODELO="gemma4" 
URL_OLLAMA="http://163.192.114.190:11435"
IMAGEN="openclaw_preservado:v1"
CONTENEDOR="openclaw_instance"

echo "⚙️ Iniciando OpenClaw..."
echo "🤖 Modelo solicitado: $MODELO"
echo "🌐 Conectando a: $URL_OLLAMA"

# 1. Detener instancia previa para evitar conflictos de puerto
docker stop $CONTENEDOR 2>/dev/null
docker rm $CONTENEDOR 2>/dev/null

# 2. Lanzar el contenedor usando tu imagen guardada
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
  openclaw gateway start

echo "----------------------------------------------------------"
echo "✅ Ejecutado con éxito."
echo "🔗 Gateway: http://tu-ip-oracle:10424"
echo "🩺 Para ver si conecta con $MODELO, usa: docker logs -f $CONTENEDOR"
echo "----------------------------------------------------------"
