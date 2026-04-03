#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TERRAFORM_DIR="$REPO_ROOT/terraform"

echo "Cleaning up Terraform working files..."
rm -rf "$TERRAFORM_DIR/.terraform"
rm -f "$TERRAFORM_DIR"/terraform.tfstate*
rm -f "$TERRAFORM_DIR"/crash.log
echo "Cleanup complete."
