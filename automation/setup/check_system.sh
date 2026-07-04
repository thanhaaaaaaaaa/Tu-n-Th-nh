#!/usr/bin/env bash
set -euo pipefail

echo "=== Enzo OS system check ==="
echo

check_cmd() {
  local name="$1"
  local cmd="$2"

  if command -v "$cmd" >/dev/null 2>&1; then
    echo "[OK] $name: $($cmd --version 2>/dev/null | head -1)"
  else
    echo "[MISSING] $name"
  fi
}

check_app() {
  local name="$1"
  local path="$2"

  if [ -d "$path" ]; then
    echo "[OK] $name: installed"
  else
    echo "[MISSING] $name"
  fi
}

check_cmd "Git" "git"
check_cmd "Python 3" "python3"
check_cmd "Node.js" "node"
check_cmd "npm" "npm"
check_cmd "Homebrew" "brew"
check_cmd "Codex CLI" "codex"

check_app "VS Code" "/Applications/Visual Studio Code.app"
check_app "Docker Desktop" "/Applications/Docker.app"

echo
echo "Done."

