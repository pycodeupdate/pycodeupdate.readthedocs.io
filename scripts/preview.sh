#!/usr/bin/env bash
# Serve the previously built documentation on localhost (default port 8000).
# Usage: bash scripts/preview.sh; override the port with PORT=8080.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
init_paths
require_python_version

SITE_DIR="$BUILD_DIR/dirhtml"
PORT="${PORT:-8000}"

if [[ ! -f "$SITE_DIR/index.html" ]]; then
    printf 'Error: built documentation not found. Run `bash scripts/build.sh` first.\n' >&2
    exit 1
fi

if [[ ! "$PORT" =~ ^[0-9]{1,5}$ ]]; then
    printf 'Error: PORT must be a number from 1 to 65535.\n' >&2
    exit 1
fi

PORT_NUMBER=$((10#$PORT))
if (( PORT_NUMBER < 1 || PORT_NUMBER > 65535 )); then
    printf 'Error: PORT must be a number from 1 to 65535.\n' >&2
    exit 1
fi

printf 'Serving documentation at http://127.0.0.1:%s/ (press Ctrl+C to stop).\n' "$PORT_NUMBER"
exec "$VENV_PYTHON" -m http.server "$PORT_NUMBER" --bind 127.0.0.1 --directory "$SITE_DIR"
