# Local documentation scripts

This directory contains Bash scripts for preparing, building, previewing, and
cleaning the local PyCodeUpdate documentation environment. They support Linux,
macOS, WSL, and Git Bash on Windows. The commands below assume you are at the
repository root. Each script locates the repository relative to its own file,
so it can also be run from another working directory by providing its path.

## Requirements

- Bash
- Git, including support for submodules
- The Python major/minor version declared in [`metadata.sh`](metadata.sh)
- A working network connection for the initial submodule and package setup

The scripts create the virtual environment at `<repository>/.venv` and write
generated documentation to `<repository>/_build/`. They do not require the
virtual environment to be activated.

## Quick start

Run setup once, then build and preview the documentation:

```bash
bash scripts/setup.sh
bash scripts/build.sh
bash scripts/preview.sh
```

Open the URL printed by `preview.sh` in your browser. The default is
<http://127.0.0.1:8000/>. Press Ctrl+C in the terminal to stop the server.

## Commands

### `setup.sh`

```bash
bash scripts/setup.sh
```

Initializes and updates Git submodules recursively, then prepares the
documentation environment:

1. Checks that the `pycodeupdate` submodule is available.
2. Finds an interpreter matching the version in `metadata.sh`.
3. Creates `.venv` if it does not exist.
4. Installs the packages in the repository's `requirements.txt` and installs
   the `pycodeupdate` submodule in editable mode.

An existing `.venv` is reused when it contains a usable interpreter of the
required version. Setup does not replace an existing environment if its
interpreter is missing or has a different version; it exits with an error and
leaves the environment unchanged. Resolve that environment intentionally
before rerunning setup.

If the required Python version is not installed, setup reports the version to
install. Download it from <https://www.python.org/downloads/> and rerun the
command. On Windows, setup can use the Python launcher (`py`) when available.

### `build.sh`

```bash
bash scripts/build.sh
```

Builds the documentation with Sphinx's `dirhtml` builder. The website is
written to `_build/dirhtml/`; Sphinx doctrees are stored in
`_build/doctrees/dirhtml/`. Warnings are treated as errors, so a build with
warnings does not report success.

The build replaces the existing `_build/` directory before generating new
output. It requires setup to have completed successfully and Sphinx to be
installed in `.venv`.

### `preview.sh`

```bash
bash scripts/preview.sh
```

Serves the existing `_build/dirhtml/` site using Python's built-in HTTP
server. It binds to `127.0.0.1` (loopback), so the preview is intended for
access from the same machine. Build the site first.

The default port is `8000`. Set `PORT` to a numeric value from `1` through
`65535` to use another port:

```bash
PORT=8080 bash scripts/preview.sh
```

### `clean.sh`

```bash
bash scripts/clean.sh
```

Removes `_build/`, including generated site files and doctrees. It does not
remove or modify `.venv`. Running it when `_build/` does not exist is safe and
reports that there is nothing to remove.

## Files in this directory

| File | Purpose |
| --- | --- |
| `setup.sh` | Initializes submodules and installs documentation dependencies. |
| `build.sh` | Builds the Sphinx site as `dirhtml` output. |
| `preview.sh` | Serves the built site on a local HTTP server. |
| `clean.sh` | Removes generated files from `_build/`. |
| `common.sh` | Shares path resolution and virtual-environment checks. |
| `metadata.sh` | Sets the required Python major/minor version. |

## Troubleshooting

- **Required Python version not found:** Install the version reported by
  setup, then run `bash scripts/setup.sh` again.
- **Existing `.venv` has the wrong version or no usable interpreter:** Setup
  intentionally leaves it unchanged. Decide how to resolve the existing
  environment before retrying; setup will not replace it automatically.
- **The `pycodeupdate` submodule is unavailable:** Check that Git is installed
  and that the repository's submodule configuration and access are available,
  then rerun setup.
- **Sphinx is not installed:** Run `bash scripts/setup.sh`, then retry the
  build.
- **No built site is found:** Run `bash scripts/build.sh` before previewing.
- **The preview port is invalid or unavailable:** Choose an unused numeric
  port between `1` and `65535`, for example `PORT=8080`.
