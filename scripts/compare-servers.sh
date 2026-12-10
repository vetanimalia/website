#!/bin/bash

# Script pour lancer deux serveurs de comparaison
#   Port 8000 → branche main (ancien site), dans un worktree
#   Port 8001 → dossier principal du dépôt (branche courante, modifications non commitées comprises)
# Usage: bash scripts/compare-servers.sh

set -e

REPO_DIR="/home/sylvain/workspace/website"
WT_DIR="$REPO_DIR/.worktrees"

echo "📁 Préparation du worktree de comparaison (main)..."

# Nettoyer le worktree existant si présent
if git -C "$REPO_DIR" worktree list | grep -q "$WT_DIR/main-compare"; then
  echo "🧹 Suppression worktree main-compare..."
  git -C "$REPO_DIR" worktree remove "$WT_DIR/main-compare" 2>/dev/null || true
fi

mkdir -p "$WT_DIR"

echo "✨ Création worktree main..."
git -C "$REPO_DIR" worktree add "$WT_DIR/main-compare" main

echo ""
echo "🔄 Vérification des branches..."
echo "✓ main-compare: $(git -C "$WT_DIR/main-compare" rev-parse --abbrev-ref HEAD)"
echo "✓ dossier principal: $(git -C "$REPO_DIR" rev-parse --abbrev-ref HEAD)"

echo ""
echo "🚀 Lancement des serveurs..."
echo "   Port 8000 → main (ancien site)"
echo "   Port 8001 → dossier principal (site en cours)"
echo ""

cd "$WT_DIR/main-compare"
python3 -m http.server 8000 > /tmp/server-8000.log 2>&1 &
PID_8000=$!
echo "✓ Serveur 8000 lancé (PID: $PID_8000)"

cd "$REPO_DIR"
python3 -m http.server 8001 > /tmp/server-8001.log 2>&1 &
PID_8001=$!
echo "✓ Serveur 8001 lancé (PID: $PID_8001)"

echo "$PID_8000" > /tmp/pid-8000.txt
echo "$PID_8001" > /tmp/pid-8001.txt

echo ""
echo "✅ Prêt pour la comparaison!"
echo ""
echo "🌐 Ouvrez dans votre navigateur:"
echo "   - http://localhost:8000  (main, ancien site)"
echo "   - http://localhost:8001  (site en cours)"
echo ""
echo "📊 Pour voir les logs:"
echo "   tail -f /tmp/server-8000.log"
echo "   tail -f /tmp/server-8001.log"
echo ""
echo "🛑 Pour arrêter les serveurs:"
echo "   bash scripts/stop-servers.sh"
