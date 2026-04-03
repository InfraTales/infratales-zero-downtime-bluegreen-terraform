#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TERRAFORM_DIR="$REPO_ROOT/terraform"
REPORT_PATH="$REPO_ROOT/deployment-report.md"

echo "Generating deployment report..."

if [ ! -d "$TERRAFORM_DIR/.terraform" ]; then
  echo "Terraform has not been initialized. Run validation or deployment first."
  exit 1
fi

{
  echo "# Deployment Report"
  echo
  echo "Generated: $(date -u +"%Y-%m-%dT%H:%M:%SZ")"
  echo
  echo "## Outputs"
  echo
  terraform -chdir="$TERRAFORM_DIR" output
} > "$REPORT_PATH"

echo "Report written to $REPORT_PATH"
