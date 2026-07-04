#!/usr/bin/env bash
set -euo pipefail

echo "=== Enzo OS Mac installer ==="
echo
echo "This script installs the basic tools for Enzo OS:"
echo "- Homebrew"
echo "- Git"
echo "- Python 3.12"
echo "- Node.js LTS"
echo "- VS Code"
echo "- Docker Desktop"
echo "- Codex CLI, if npm is available"
echo

if ! command -v xcode-select >/dev/null 2>&1; then
  echo "xcode-select was not found. Please install Apple Command Line Tools first."
  exit 1
fi

if ! xcode-select -p >/dev/null 2>&1; then
  echo "Installing Apple Command Line Tools..."
  xcode-select --install || true
  echo "After the Apple installer finishes, run this file again."
  exit 0
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ -x /usr/local/bin/brew ]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
else
  echo "Homebrew already installed."
fi

if command -v brew >/dev/null 2>&1; then
  echo "Updating Homebrew..."
  brew update

  echo "Installing command line tools..."
  brew install git python@3.12 node

  echo "Installing desktop apps..."
  brew install --cask visual-studio-code docker
else
  echo "Homebrew is still not available. Please reopen Terminal and run this file again."
  exit 1
fi

if command -v npm >/dev/null 2>&1; then
  echo "Installing Codex CLI from the OpenAI npm package..."
  npm install -g @openai/codex
else
  echo "npm is not available yet. Reopen Terminal and run this file again."
fi

echo
echo "Installation finished. Run check_system.sh to verify."

