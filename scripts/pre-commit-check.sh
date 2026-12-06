#!/usr/bin/env bash
set -euo pipefail

echo "Running local Terraform fmt & validate..."
terraform fmt -check -recursive
echo "Pre-commit checks passed."
