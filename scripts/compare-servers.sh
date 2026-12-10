#!/bin/bash

# Script pour lancer deux serveurs de comparaison (main et refonte-maquettes)
# Usage: bash scripts/compare-servers.sh

set -e

REPO_DIR="/home/sylvain/workspace/website"
WT_DIR="$REPO_DIR/.worktrees"

echo "📁 Création des worktrees pour comparaison..."

# Nettoyer les worktrees existants si présents
if git -C "$REPO_DIR" worktree list | grep -q "$WT_DIR/main-compare"; then
  echo "🧹 Suppression worktree main-compare..."
  git -C "$REPO_DIR" worktree remove "$WT_DIR/main-compare" 2>/dev/null || true
fi

if git -C "$REPO_DIR" worktree list | grep -q "$WT_DIR/maquettes-compare"; then
  echo "🧹 Suppression worktree maquettes-compare..."
  git -C "$REPO_DIR" worktree remove "$WT_DIR/maquettes-compare" 2>/dev/null || true
fi

# Créer les répertoires
mkdir -p "$WT_DIR"

# Créer les worktrees avec les bonnes branches
echo "✨ Création worktree main..."
git -C "$REPO_DIR" worktree add "$WT_DIR/main-compare" main

echo "✨ Création worktree refonte-maquettes..."
git -C "$REPO_DIR" worktree add "$WT_DIR/maquettes-compare" refonte-maquettes

# Vérifier les branches
echo ""
echo "🔄 Vérification des branches..."
echo "✓ main-compare: $(cd $WT_DIR/main-compare && git rev-parse --abbrev-ref HEAD)"
echo "✓ maquettes-compare: $(cd $WT_DIR/maquettes-compare && git rev-parse --abbrev-ref HEAD)"

# Lancer les serveurs
echo ""
echo "🚀 Lancement des serveurs..."
echo "   Port 8000 → main (branche principale)"
echo "   Port 8001 → refonte-maquettes (nouvelles maquettes)"
echo ""

cd "$WT_DIR/main-compare"
python3 -m http.server 8000 > /tmp/server-8000.log 2>&1 &
PID_8000=$!
echo "✓ Serveur 8000 lancé (PID: $PID_8000)"

cd "$WT_DIR/maquettes-compare"
python3 -m http.server 8001 > /tmp/server-8001.log 2>&1 &
PID_8001=$!
echo "✓ Serveur 8001 lancé (PID: $PID_8001)"

# Sauvegarder les PIDs pour plus tard
echo "$PID_8000" > /tmp/pid-8000.txt
echo "$PID_8001" > /tmp/pid-8001.txt

echo ""
echo "✅ Prêt pour la comparaison!"
echo ""
echo "🌐 Ouvrez dans votre navigateur:"
echo "   - http://localhost:8000  (main)"
echo "   - http://localhost:8001  (refonte-maquettes)"
echo ""
echo "📊 Pour voir les logs:"
echo "   tail -f /tmp/server-8000.log"
echo "   tail -f /tmp/server-8001.log"
echo ""
echo "🛑 Pour arrêter les serveurs:"
echo "   bash scripts/stop-servers.sh"
echo ""
echo "🧹 Pour nettoyer manuellement les worktrees:"
echo "   git -C $REPO_DIR worktree remove $WT_DIR/main-compare"
echo "   git -C $REPO_DIR worktree remove $WT_DIR/maquettes-compare"
echo "   rm -rf $WT_DIR"
