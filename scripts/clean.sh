#!/usr/bin/env bash
# Remove generated documentation from _build/ without changing the virtualenv.
# Usage: bash scripts/clean.sh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
init_paths

if [[ -d "$BUILD_DIR" ]]; then
    rm -rf "$BUILD_DIR"
    printf 'Removed generated documentation from %s.\n' "$BUILD_DIR"
else
    printf 'No generated documentation to remove.\n'
fi
