terraform {
  required_version = ">= 1.6.0"
}

provider "aws" {
  region = "us-east-1"
}

module "iam" {
  source = "../../../../modules/iam"

  name_prefix = "prod-platform"

  tags = {
    environment = "prod"
    managed_by  = "terraform"
    stack       = "security"
  }
}

module "kms" {
  source = "../../../../modules/kms"

  name_prefix        = "prod-platform"
  eks_principal_arns = [module.iam.cluster_role_arn, module.iam.node_role_arn]

  tags = {
    environment = "prod"
    managed_by  = "terraform"
    stack       = "security"
  }
}

output "cluster_role_arn" {
  value = module.iam.cluster_role_arn
}

output "node_role_arn" {
  value = module.iam.node_role_arn
}

output "kms_key_arn" {
  value = module.kms.key_arn
}

output "ebs_csi_pod_identity_role_arn" {
  value = module.iam.ebs_csi_pod_identity_role_arn
}
