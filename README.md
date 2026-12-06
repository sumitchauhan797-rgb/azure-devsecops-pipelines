# Azure DevSecOps CI/CD Pipelines

![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-Reusable_Workflows-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)
![DevSecOps](https://img.shields.io/badge/DevSecOps-Checkov_%26_TFSec-A78BFA?style=for-the-badge)
![FinOps](https://img.shields.io/badge/Cost_Estimation-Infracost-10B981?style=for-the-badge)

Reusable multi-stage CI/CD pipeline templates for **Azure Landing Zone** deployments across `Dev`, `Test`, and `UAT` environments.

## Pipeline Architecture

```mermaid
flowchart LR
    V[1. Validate & Format] --> S[2. Security Scan - tfsec/checkov]
    S --> C[3. Cost Estimation - Infracost]
    C --> A[4. Terraform Apply]
    A --> D[5. Scheduled Drift Detection]
```

## Repository Structure

```text
azure-devsecops-pipelines/
├── .github/
│   └── workflows/
│       ├── landing-zone-cicd.yml   # Main orchestrator workflow
│       └── drift-detection.yml     # Scheduled nightly drift check
├── templates/
│   ├── validate.yml                # fmt, validate, tflint
│   ├── security-scan.yml           # Checkov & tfsec SAST
│   ├── cost-estimation.yml         # Infracost PR comment
│   └── apply.yml                   # Environment-gated apply
├── scripts/
│   └── pre-commit-check.sh         # Local developer pre-commit validation
├── LICENSE
└── README.md
```

## Quick Start

Reference the reusable workflow in your Landing Zone repository:

```yaml
jobs:
  deploy:
    uses: sumitchauhan797-rgb/azure-devsecops-pipelines/.github/workflows/landing-zone-cicd.yml@main
    with:
      environment: dev
```
