#!/usr/bin/env bash
set -euo pipefail

PORT="${1:-8080}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SITE_DIR="$ROOT_DIR/impossible-lab-site"

if [[ ! -d "$SITE_DIR" ]]; then
  echo "Site directory not found: $SITE_DIR"
  exit 1
fi

if ! [[ "$PORT" =~ ^[0-9]+$ ]] || (( PORT < 1 || PORT > 65535 )); then
  echo "Invalid port: $PORT"
  echo "Usage: ./start_site.sh [port]"
  exit 1
fi

if command -v python3 >/dev/null 2>&1; then
  PYTHON_CMD="python3"
elif command -v python >/dev/null 2>&1; then
  PYTHON_CMD="python"
else
  echo "Python is required but not found."
  exit 1
fi

echo "Starting local site server..."
echo "Directory: $SITE_DIR"
echo "URL: http://localhost:$PORT"
echo "Press Ctrl+C to stop."

cd "$SITE_DIR"
exec "$PYTHON_CMD" -m http.server "$PORT"
