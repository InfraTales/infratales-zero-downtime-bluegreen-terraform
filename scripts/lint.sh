#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TERRAFORM_DIR="$REPO_ROOT/terraform"

echo "Running terraform fmt check..."
(cd "$REPO_ROOT" && terraform fmt -check -recursive terraform)

if command -v tflint >/dev/null 2>&1; then
  echo "Running tflint..."
  (cd "$TERRAFORM_DIR" && tflint --recursive)
else
  echo "tflint not installed; skipping Terraform linting beyond fmt."
fi

echo "Linting complete."
