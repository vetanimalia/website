#!/bin/bash

# Script pour arrêter proprement les serveurs et nettoyer les worktrees
# Usage: bash scripts/stop-servers.sh

set -e

REPO_DIR="/home/sylvain/workspace/website"
WT_DIR="$REPO_DIR/.worktrees"

echo "🛑 Arrêt des serveurs..."

# Arrêter les serveurs Python
if pkill -f 'http.server 8000'; then
  echo "✓ Serveur port 8000 arrêté"
else
  echo "ℹ️  Serveur port 8000 pas trouvé"
fi

if pkill -f 'http.server 8001'; then
  echo "✓ Serveur port 8001 arrêté"
else
  echo "ℹ️  Serveur port 8001 pas trouvé"
fi

# Nettoyer les fichiers de log
if [ -f /tmp/server-8000.log ]; then
  rm /tmp/server-8000.log
  echo "✓ Log serveur 8000 supprimé"
fi

if [ -f /tmp/server-8001.log ]; then
  rm /tmp/server-8001.log
  echo "✓ Log serveur 8001 supprimé"
fi

# Nettoyer les fichiers PID
if [ -f /tmp/pid-8000.txt ]; then
  rm /tmp/pid-8000.txt
fi

if [ -f /tmp/pid-8001.txt ]; then
  rm /tmp/pid-8001.txt
fi

echo ""
echo "🧹 Nettoyage des worktrees..."

# Vérifier et supprimer les worktrees
if [ -d "$WT_DIR/main-compare" ]; then
  if git -C "$REPO_DIR" worktree list | grep -q "main-compare"; then
    git -C "$REPO_DIR" worktree remove "$WT_DIR/main-compare"
    echo "✓ Worktree main-compare supprimé"
  fi
fi

if [ -d "$WT_DIR/maquettes-compare" ]; then
  if git -C "$REPO_DIR" worktree list | grep -q "maquettes-compare"; then
    git -C "$REPO_DIR" worktree remove "$WT_DIR/maquettes-compare"
    echo "✓ Worktree maquettes-compare supprimé"
  fi
fi

# Nettoyer les répertoires vides
if [ -d "$WT_DIR" ]; then
  rmdir "$WT_DIR" 2>/dev/null && echo "✓ Répertoire .worktrees supprimé" || echo "ℹ️  Répertoire .worktrees pas vide"
fi

echo ""
echo "✅ Nettoyage terminé!"
echo ""
echo "📊 État des worktrees:"
git -C "$REPO_DIR" worktree list
