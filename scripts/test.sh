#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

echo "Running unit tests..."
python3 -m unittest discover -s "$REPO_ROOT/tests/unit" -p '*.py'
echo "Unit tests complete."
