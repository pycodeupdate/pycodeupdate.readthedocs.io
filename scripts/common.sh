#!/usr/bin/env bash

# Resolve repository paths, load the configured Python version, and locate .venv.
init_paths() {
    SCRIPTS_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
    REPO_ROOT="$(cd -- "$SCRIPTS_DIR/.." && pwd)"
    local metadata_file="$SCRIPTS_DIR/metadata.sh"
    if [[ ! -f "$metadata_file" ]]; then
        printf 'Error: script metadata not found: %s\n' "$metadata_file" >&2
        exit 1
    fi
    source "$metadata_file"
    if [[ ! "$PYTHON_VERSION" =~ ^[0-9]+\.[0-9]+$ ]]; then
        printf 'Error: invalid Python version in %s; expected MAJOR.MINOR.\n' \
            "$metadata_file" >&2
        exit 1
    fi
    VENV_DIR="$REPO_ROOT/.venv"
    BUILD_DIR="$REPO_ROOT/_build"
    VENV_PYTHON=""

    if [[ -x "$VENV_DIR/bin/python" ]]; then
        VENV_PYTHON="$VENV_DIR/bin/python"
    elif [[ -x "$VENV_DIR/Scripts/python.exe" ]]; then
        VENV_PYTHON="$VENV_DIR/Scripts/python.exe"
    fi
}

# Fail with setup guidance when the repository virtualenv is unavailable.
require_venv() {
    if [[ -z "$VENV_PYTHON" ]]; then
        printf 'Error: .venv has no usable Python interpreter. Run `bash scripts/setup.sh` to create it.\n' >&2
        exit 1
    fi
}

# Require the virtualenv interpreter to match metadata.sh without modifying it.
require_python_version() {
    require_venv

    local version
    version="$("$VENV_PYTHON" -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')"
    if [[ "$version" != "$PYTHON_VERSION" ]]; then
        printf 'Error: .venv uses Python %s; Python %s is required. The environment was left unchanged.\n' \
            "$version" "$PYTHON_VERSION" >&2
        exit 1
    fi
}
