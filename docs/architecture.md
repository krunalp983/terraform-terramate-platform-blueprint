# Architecture

## Design Goals

- Keep Terraform code modular and environment-agnostic
- Use Terramate to orchestrate stack execution across environments
- Keep environment-specific values in stack directories

## Layers

1. `modules/network` builds VPC and private subnets
2. `modules/eks` builds EKS cluster and managed node groups
3. `stacks/<env>/<region>/<component>` composes modules per environment

## Recommended Promotion Model

1. Validate in `dev`
2. Promote to `stage` after review
3. Promote to `prod` with explicit approval

## Security Baseline

- Encryption enabled for EKS control plane secrets
- Endpoint set to private by default
- Node and cluster IAM roles are explicit inputs
