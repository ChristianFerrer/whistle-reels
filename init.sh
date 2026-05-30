#!/usr/bin/env bash
# Whistle Reels — Inicializador del repo
# Uso: bash init.sh [github-username]

set -e

GITHUB_USER="${1:-}"

echo "🎬 Inicializando repo Whistle Reels..."

# Git init
if [ ! -d ".git" ]; then
  git init -b main
  echo "✅ Git inicializado"
else
  echo "ℹ️  Git ya estaba inicializado"
fi

# Copiar .env.example a .env si no existe
if [ ! -f ".env" ]; then
  cp .env.example .env
  echo "✅ Creado .env (rellénalo con tus API keys antes de usar scripts)"
fi

# Primer commit
git add .
if git diff --cached --quiet; then
  echo "ℹ️  Nada nuevo que commitear"
else
  git commit -m "init: repo Whistle Reels con brief, estrategia, reel-001 y reel-002 listos"
  echo "✅ Primer commit hecho"
fi

# Crear repo en GitHub si se pasó usuario y existe gh CLI
if [ -n "$GITHUB_USER" ] && command -v gh &> /dev/null; then
  echo "🚀 Creando repo privado en GitHub..."
  gh repo create whistle-reels --private --source=. --remote=origin --push
  echo "✅ Repo creado y subido a github.com/$GITHUB_USER/whistle-reels"
elif [ -n "$GITHUB_USER" ]; then
  echo "⚠️  gh CLI no instalado. Crea el repo manualmente en github.com/new"
  echo "   Luego ejecuta:"
  echo "   git remote add origin git@github.com:$GITHUB_USER/whistle-reels.git"
  echo "   git push -u origin main"
fi

echo ""
echo "🎉 Listo. Próximos pasos:"
echo "   1. Rellena .env con tus API keys (cuando uses scripts)"
echo "   2. Lee README.md y empieza por 02-scripts/reel-001-cada-4-minutos.md"
echo "   3. Crea cuenta HeyGen + Google AI Studio + CapCut"
