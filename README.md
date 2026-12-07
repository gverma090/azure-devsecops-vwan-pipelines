# Azure DevSecOps & vWAN CI/CD Pipelines

[![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-DevSecOps-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)](https://github.com/features/actions)
[![Checkov](https://img.shields.io/badge/Checkov-Policy_as_Code-00D2FF?style=for-the-badge)](https://www.checkov.io/)
[![Infracost](https://img.shields.io/badge/Infracost-FinOps-A78BFA?style=for-the-badge)](https://www.infracost.io/)

Reusable multi-stage DevSecOps pipeline templates for validating, security-scanning, cost-estimating, deploying, and drift-detecting **Azure Landing Zones** and **Azure Virtual WAN (vWAN)** infrastructure.

## Pipeline Architecture

```mermaid
flowchart LR
    A[Validate & Fmt] --> B[Security Scan - Checkov/tfsec]
    B --> C[Cost Estimation - Infracost]
    C --> D{Manual Approval}
    D -->|Approved| E[Terraform Apply]
    E --> F[Scheduled Drift Detection]
```

## Stages Included
1. **Validate:** `terraform fmt -check`, `terraform validate`, and TFLint.
2. **Security Scan:** Static IaC analysis with Checkov & tfsec against Management-Level Policy baselines.
3. **Cost Estimation:** Automated Infracost PR comments for Workload, Shared Services, and Security subscriptions.
4. **Apply:** OIDC-authenticated deployment to `DEV`, `TEST`, `UAT`, and `PROD`.
5. **Drift Detection:** Scheduled nightly `terraform plan -detailed-exitcode` with alerting.

## Quick Start

```bash
pwsh ./scripts/drift-check.ps1 -Environment prod
```
