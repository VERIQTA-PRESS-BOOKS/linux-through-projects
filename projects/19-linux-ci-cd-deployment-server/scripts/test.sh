#!/usr/bin/env bash

set -Eeuo pipefail

PROJECT_DIR="$(
    cd "$(dirname "${BASH_SOURCE[0]}")/.." \
    && pwd
)"

cd "${PROJECT_DIR}/application"

echo "Running Python syntax validation."

python3 -m py_compile \
    app.py \
    test_app.py

echo "Running automated tests."

python3 -m unittest -v
