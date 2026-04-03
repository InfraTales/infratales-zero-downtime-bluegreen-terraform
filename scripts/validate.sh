#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TERRAFORM_DIR="$REPO_ROOT/terraform"

echo "Validating Terraform in $TERRAFORM_DIR..."
(cd "$TERRAFORM_DIR" && terraform init -backend=false -input=false)
(cd "$TERRAFORM_DIR" && terraform validate)
echo "Validation complete."
