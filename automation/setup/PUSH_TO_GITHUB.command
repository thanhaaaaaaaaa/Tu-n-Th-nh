#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT_DIR"

echo "=== Push Enzo OS to GitHub ==="
echo
echo "Repository:"
git remote -v || true
echo

if command -v gh >/dev/null 2>&1; then
  if ! gh auth status >/dev/null 2>&1; then
    echo "GitHub CLI is installed, but not logged in."
    echo "Starting GitHub login..."
    gh auth login
  fi
fi

echo "Pushing main branch to GitHub..."
git push -u origin main

echo
echo "Done."
read -r -p "Press Enter to close..."

