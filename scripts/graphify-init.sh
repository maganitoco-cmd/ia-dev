#!/bin/bash
# graphify-init.sh — Hook post-commit / init script for Graphify
# Instala graphify, construye el grafo inicial, configura hook post-commit
set -e

echo "📦 Instalando graphify..."
pip install graphify 2>/dev/null || pip3 install graphify

echo "🔍 Construyendo grafo inicial..."
graphify . --incremental

echo "🔧 Instalando hook post-commit..."
HOOK=".git/hooks/post-commit"
cat > "$HOOK" << 'HOOK'
#!/bin/bash
# Auto-update graphify knowledge graph on each commit
# Solo corre si graphify está instalado
if command -v graphify &>/dev/null; then
    graphify . --incremental 2>/dev/null &
fi
HOOK
chmod +x "$HOOK"

echo "✅ Listo. El grafo se actualizará automáticamente en cada commit."