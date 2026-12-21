#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT_DIR"

clear
echo "=========================================="
echo "       KALYAN AI VIDEO GENERATOR"
echo "=========================================="
echo
echo "This setup installs only missing requirements."
echo "It uses the official Homebrew installer and packages."
echo "macOS may ask for your Mac login password."
echo

if [ "$(uname -s)" != "Darwin" ]; then
  echo "This launcher is only for macOS."
  read -r -p "Press Enter to close..."
  exit 1
fi

if ! xcode-select -p >/dev/null 2>&1; then
  echo "Apple Command Line Tools are required. Starting Apple's installer..."
  xcode-select --install || true
  echo
  echo "Finish the Apple installer, then double-click this file again."
  read -r -p "Press Enter to close..."
  exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Installing it from the official source..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if ! command -v brew >/dev/null 2>&1; then
  for brew_path in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$brew_path" ]; then
      eval "$("$brew_path" shellenv)"
      break
    fi
  done
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew setup did not finish. Please reopen this launcher."
  read -r -p "Press Enter to close..."
  exit 1
fi

echo
echo "Installing/checking Node.js and Python..."
brew install node python@3.11

echo
echo "Starting Agnes Video Generator..."
echo "Keep this window open while using the app."
echo "When the server starts, open http://localhost:8765"
echo
bash "$ROOT_DIR/scripts/start.sh"
