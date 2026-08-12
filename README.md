# Terraform + Terramate Platform Blueprint

Production-style Platform Engineering starter that combines Terraform modules with Terramate stack orchestration for multi-environment infrastructure delivery.

## What This Repository Demonstrates

- Terraform modules for reusable infrastructure components
- Terramate stack structure for environment orchestration
- Environment separation for dev, stage, and prod
- Layered stack dependencies: network -> security -> eks
- IAM roles for EKS control plane and node groups
- KMS key management for EKS secret encryption
- EKS managed add-ons (CoreDNS, kube-proxy, VPC CNI, EBS CSI)
- EKS access entries and policy associations
- IRSA + Pod Identity foundations for workload IAM
- CI validation for Terraform formatting and stack validation
- Security and operations documentation foundations

## Repository Layout

```text
modules/                             Reusable Terraform modules
  network/                           VPC and subnet primitives
  iam/                               EKS cluster and node IAM roles
  kms/                               KMS key and alias for EKS encryption
  eks/                               EKS cluster, node groups, add-ons, access
  irsa/                              OIDC provider and workload IAM roles
stacks/                              Terramate stack roots
  dev/us-east-1/{network,security,eks}/       Dev environment stacks
  stage/us-east-1/{network,security,eks}/     Stage environment stacks
  prod/us-east-1/{network,security,eks}/      Prod environment stacks
scripts/                             Helper scripts for ordered execution
.github/workflows/                   CI workflows
docs/                                Architecture and operations notes
```

## Prerequisites

- Terraform >= 1.6
- Terramate >= 0.9
- AWS credentials for target account(s)

## Quick Start

```bash
# from repository root
terraform fmt -recursive

# optional checks if Terramate is installed
terramate list

# validate all stacks quickly
find stacks -mindepth 3 -maxdepth 3 -type d | while read -r d; do
  terraform -chdir="$d" init -backend=false
  terraform -chdir="$d" validate
done
```

## Safe Apply Order

Use dependency-ordered execution per environment.

```bash
./scripts/run-env.sh dev plan
./scripts/run-env.sh dev apply
```

Execution order is always:

1. network
2. security
3. eks

For apply operations, the script blocks EKS apply when network or security state is missing.

## CI

The workflow validates:

- Terraform formatting
- Terraform initialization with backend disabled
- Terraform validation for each stack

## Roadmap

- Add policy checks (OPA/Conftest or Checkov)
- Add observability addon stacks for EKS workloads
- Add cost visibility and budget alerts
- Add dedicated Terraform backends for each stack/environment

## License

MIT
