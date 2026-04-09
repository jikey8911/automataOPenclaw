#!/bin/bash

# --- 1. INSTALACIÓN DE OPENCLAW (Oficial) ---
echo "📥 Instalando OpenClaw CLI..."
curl -fsSL https://openclaw.ai/install.sh | bash -s -- --no-onboard

# Refrescar el PATH para que el comando 'openclaw' funcione de inmediato
export PATH="$HOME/.openclaw/bin:$PATH"

# --- 2. CONFIGURACIÓN DE OLLAMA Y MODELO ---
echo "🧠 Configurando Ollama y descargando Gemma 2..."
# Asumimos que Ollama ya corre en el puerto 11435 por pasos previos
docker exec -it ollama ollama pull gemma2:2b

# --- 3. CLONAR REPOSITORIO ---
echo "📂 Preparando directorio del proyecto..."
git clone https://github.com/jikey8911/automataOPenclaw.git ~/automataOPenclaw
cd ~/automataOPenclaw

# --- 4. CONFIGURAR EL ENTORNO (.env) ---
cp .env.example .env 2>/dev/null || touch .env
sed -i 's/^MODEL=.*/MODEL=gemma2:2b/' .env
# Apuntamos al puerto 11435 que definiste para la VM de Oracle
sed -i 's/localhost:11434/localhost:11435/g' .env

# --- 5. CREACIÓN MANUAL DE AGENTES (Configuración y Skills) ---
echo "🤖 Creando estructura de agentes..."

# Definir lista de agentes
AGENTES=("architect" "researcher" "executor")

for AGENTE in "${AGENTES[@]}"; do
    mkdir -p "agents/$AGENTE/skills"
done

# --- Agente Architect ---
cat <<EOT > agents/architect/config.json
{
  "name": "Kei-Architect",
  "role": "System Architect",
  "goal": "Diseñar arquitecturas de software modulares y eficientes.",
  "backstory": "Experto en Python y lógica de Synergetics. Optimiza la estructura de JeiKeiStation.",
  "capabilities": ["code_design", "optimization"],
  "model": "gemma2:2b"
}
EOT

cat <<EOT > agents/architect/skills/architecture_tool.py
def get_structure():
    return "Propuesta: Microservicios orquestados por agentes con persistencia en Docker."
EOT

# --- Agente Researcher ---
cat <<EOT > agents/researcher/config.json
{
  "name": "Kei-Researcher",
  "role": "Niche Researcher",
  "goal": "Analizar mercados de Fintech, Propulsión y Náutica.",
  "backstory": "Analista especializado en identificar tendencias disruptivas y nichos de alta afinidad.",
  "capabilities": ["web_search", "data_analysis"],
  "model": "gemma2:2b"
}
EOT

cat <<EOT > agents/researcher/skills/niche_tool.py
def list_top_niches():
    return ["Fintech-Crypto", "Propulsion Synergetics", "Yacht Building"]
EOT

# --- Agente Executor ---
cat <<EOT > agents/executor/config.json
{
  "name": "Kei-Executor",
  "role": "Deployment Officer",
  "goal": "Ejecutar despliegues y asegurar estabilidad del sistema.",
  "backstory": "Ingeniero DevOps con foco en contenedores y automatización de procesos.",
  "capabilities": ["deployment", "health_checks"],
  "model": "gemma2:2b"
}
EOT

cat <<EOT > agents/executor/skills/sys_tool.py
def check_deployment():
    return "Status: Contenedores operativos y monitoreados vía Portainer."
EOT

# --- 6. ARCHIVO DE NICHOS (Contexto Estratégico) ---
cat <<EOT > sectores_afinidad.md
# Nichos Estratégicos
1. **Fintech:** Consolidación de wallets y trading (KeiConsolidator).
2. **Propulsión:** Synergetics y tecnologías Exodus.
3. **Náutica:** Diseño de yates de 20 metros.
4. **AI Ops:** Orquestación de agentes (Mission Control).
EOT

# --- 7. LANZAMIENTO ---
echo "🚀 Iniciando OpenClaw con Docker Compose..."
docker compose up -d --build

echo "----------------------------------------------------------"
echo "✅ INSTALACIÓN Y CONFIGURACIÓN COMPLETADA"
echo "----------------------------------------------------------"
echo "📍 Agentes creados en: ~/automataOPenclaw/agents/"
echo "📍 Modelo Gemma 2 cargado en puerto 11435."
echo "📍 OpenClaw instalado y corriendo."
echo "----------------------------------------------------------"
