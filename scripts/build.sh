#!/usr/bin/env bash
# Build the Sphinx documentation as dirhtml pages in _build/dirhtml.
# Usage: bash scripts/build.sh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
init_paths
require_python_version

if ! "$VENV_PYTHON" -c 'import sphinx' >/dev/null 2>&1; then
    printf 'Error: Sphinx is not installed in .venv. Run `bash scripts/setup.sh` first.\n' >&2
    exit 1
fi

rm -rf "$BUILD_DIR"

"$VENV_PYTHON" -m sphinx -W -d "$BUILD_DIR/doctrees/dirhtml" \
    -b dirhtml "$REPO_ROOT" "$BUILD_DIR/dirhtml"

printf 'Documentation outputs are in %s.\n' "$BUILD_DIR"
