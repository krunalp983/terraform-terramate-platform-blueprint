# Operations Guide

## Validate Before Changes

```bash
terraform fmt -recursive
find stacks -mindepth 3 -maxdepth 3 -type d | while read -r d; do
  terraform -chdir="$d" init -backend=false
  terraform -chdir="$d" validate
done
```

## Suggested Terramate Commands

```bash
terramate list
terramate run --changed -- terraform plan
```

## Ordered Environment Execution

Use the helper script to enforce stack dependency order.

```bash
./scripts/run-env.sh dev validate
./scripts/run-env.sh dev plan
./scripts/run-env.sh dev apply
```

The script executes stacks in this order:

1. network
2. security
3. eks

For apply, it requires existing network and security state before continuing to EKS.

## Deployment Safety Notes

- Promote changes from dev to stage to prod
- Use separate state backends per environment
- Require pull request review for prod changes
