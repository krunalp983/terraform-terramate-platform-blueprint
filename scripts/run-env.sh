#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <env> <validate|plan|apply>"
  echo "Example: $0 dev plan"
  exit 1
fi

env_name="$1"
action="$2"
region="us-east-1"

case "$env_name" in
  dev|stage|prod) ;;
  *)
    echo "Invalid environment: $env_name"
    echo "Allowed: dev, stage, prod"
    exit 1
    ;;
esac

case "$action" in
  validate|plan|apply) ;;
  *)
    echo "Invalid action: $action"
    echo "Allowed: validate, plan, apply"
    exit 1
    ;;
esac

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
stack_root="$repo_root/stacks/$env_name/$region"

network_stack="$stack_root/network"
security_stack="$stack_root/security"
eks_stack="$stack_root/eks"

for stack in "$network_stack" "$security_stack" "$eks_stack"; do
  if [[ ! -d "$stack" ]]; then
    echo "Missing stack directory: $stack"
    exit 1
  fi
done

run_stack() {
  local stack_dir="$1"

  echo "==> $action: ${stack_dir#$repo_root/}"
  terraform -chdir="$stack_dir" init -backend=false >/tmp/tf-init.log

  case "$action" in
    validate)
      terraform -chdir="$stack_dir" validate
      ;;
    plan)
      terraform -chdir="$stack_dir" plan -out=tfplan
      ;;
    apply)
      terraform -chdir="$stack_dir" apply -auto-approve
      ;;
  esac
}

if [[ "$action" == "apply" ]]; then
  if [[ ! -f "$network_stack/terraform.tfstate" ]]; then
    echo "Cannot apply EKS dependency chain: missing network state at $network_stack/terraform.tfstate"
    echo "Run validate/plan/apply for network first."
    exit 1
  fi

  if [[ ! -f "$security_stack/terraform.tfstate" ]]; then
    echo "Cannot apply EKS dependency chain: missing security state at $security_stack/terraform.tfstate"
    echo "Run validate/plan/apply for security first."
    exit 1
  fi
fi

run_stack "$network_stack"
run_stack "$security_stack"
run_stack "$eks_stack"

echo "Completed: env=$env_name action=$action"
