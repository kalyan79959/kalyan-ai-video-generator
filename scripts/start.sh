#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js 18+ is required. Install it from https://nodejs.org/"
  exit 1
fi

if ! node -e 'process.exit(Number(process.versions.node.split(".")[0]) >= 18 ? 0 : 1)' 2>/dev/null; then
  echo "Node.js 18+ is required."
  exit 1
fi

PYTHON_BIN=""
for candidate in python3 python; do
  if command -v "$candidate" >/dev/null 2>&1 && "$candidate" -c 'import sys; sys.exit(0 if sys.version_info >= (3,10) else 1)' 2>/dev/null; then
    PYTHON_BIN="$candidate"
    break
  fi
done

if [ -z "$PYTHON_BIN" ]; then
  echo "Python 3.10+ is required."
  exit 1
fi

OUTPUT_HOME="$ROOT_DIR/Generated-Videos/.agnes-home"
mkdir -p "$OUTPUT_HOME/workspace" "$OUTPUT_HOME/config"

echo "Starting the official Agnes Video Generator..."
echo "Generated project files are stored inside:"
echo "$OUTPUT_HOME/workspace"
echo "Final videos are named final_video.mp4 inside each task folder."
echo "You can also use the Download button in the Agnes web interface."
echo "Keep this Terminal window open while using the app."
echo "When ready, open http://localhost:8765"
exec npx --yes free-short-video --no-open --home "$OUTPUT_HOME"
