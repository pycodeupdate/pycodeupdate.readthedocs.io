#!/usr/bin/env bash
# Initialize submodules and install documentation dependencies in repository .venv.
# Usage: bash scripts/setup.sh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"
init_paths

if ! command -v git >/dev/null 2>&1; then
    printf 'Error: Git is required to initialize the repository submodules.\n' >&2
    exit 1
fi

printf 'Initializing and updating Git submodules...\n'
git -C "$REPO_ROOT" submodule update --init --recursive
printf 'Git submodules are initialized and up to date.\n'

if [[ ! -f "$REPO_ROOT/pycodeupdate/pyproject.toml" ]]; then
    printf 'Error: the pycodeupdate submodule is unavailable after updating submodules.\n' >&2
    exit 1
fi

python_version() {
    "$@" -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")'
}

if [[ -e "$VENV_DIR" || -L "$VENV_DIR" ]]; then
    if [[ -z "$VENV_PYTHON" ]]; then
        printf 'Error: %s exists but has no usable Python interpreter. The environment was left unchanged.\n' \
            "$VENV_DIR" >&2
        exit 1
    fi

    version="$(python_version "$VENV_PYTHON")"
    if [[ "$version" != "$PYTHON_VERSION" ]]; then
        printf 'Error: %s uses Python %s; Python %s is required. The environment was left unchanged.\n' \
            "$VENV_DIR" "$version" "$PYTHON_VERSION" >&2
        exit 1
    fi
else
    python_command=()
    for candidate in "python${PYTHON_VERSION}" python3 python; do
        if command -v "$candidate" >/dev/null 2>&1; then
            version="$(python_version "$candidate" 2>/dev/null || true)"
            if [[ "$version" == "$PYTHON_VERSION" ]]; then
                python_command=("$candidate")
                break
            fi
        fi
    done

    if [[ ${#python_command[@]} -eq 0 ]] && command -v py >/dev/null 2>&1; then
        version="$(python_version py "-${PYTHON_VERSION}" 2>/dev/null || true)"
        if [[ "$version" == "$PYTHON_VERSION" ]]; then
            python_command=(py "-${PYTHON_VERSION}")
        fi
    fi

    if [[ ${#python_command[@]} -eq 0 ]]; then
        printf 'Python %s is required. Download and install it from https://www.python.org/downloads/, then rerun `bash scripts/setup.sh`.\n' \
            "$PYTHON_VERSION" >&2
        exit 1
    fi

    "${python_command[@]}" -m venv "$VENV_DIR"
    init_paths
fi

require_python_version
"$VENV_PYTHON" -m pip install -r "$REPO_ROOT/requirements.txt"
"$VENV_PYTHON" -m pip install --editable "$REPO_ROOT/pycodeupdate"
printf 'Documentation environment is ready.\n'
