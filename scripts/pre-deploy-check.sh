#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TERRAFORM_DIR="$REPO_ROOT/terraform"

echo "Checking prerequisites..."

if ! command -v terraform >/dev/null 2>&1; then
  echo "Terraform not found in PATH."
  exit 1
fi

if [ ! -d "$TERRAFORM_DIR" ]; then
  echo "Terraform directory not found: $TERRAFORM_DIR"
  exit 1
fi

if ! find "$TERRAFORM_DIR" -name '*.tf' -print -quit | grep -q .; then
  echo "No Terraform files found under $TERRAFORM_DIR"
  exit 1
fi

echo "Ready to validate or plan the stack."
