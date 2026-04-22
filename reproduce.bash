#!/usr/bin/env bash

set -euo pipefail

rm -rf test-venv

python3.11 -mvenv test-venv
# need older pip to produce .egg-info
test-venv/bin/python -mpip install pip==22.3.1
test-venv/bin/pip install ./empty-package

echo Before pip uninstall
ls -l test-venv/lib/python3.11/

uv pip uninstall --python test-venv/bin/python empty-package

echo After pip uninstall
ls -l test-venv/lib/python3.11/
