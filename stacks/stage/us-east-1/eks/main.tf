terraform {
  required_version = ">= 1.6.0"
}

provider "aws" {
  region = "us-east-1"
}

data "terraform_remote_state" "network" {
  backend = "local"

  config = {
    path = "../network/terraform.tfstate"
  }
}

data "terraform_remote_state" "security" {
  backend = "local"

  config = {
    path = "../security/terraform.tfstate"
  }
}

module "eks" {
  source = "../../../../modules/eks"

  name_prefix        = "stage-platform"
  cluster_role_arn   = data.terraform_remote_state.security.outputs.cluster_role_arn
  node_role_arn      = data.terraform_remote_state.security.outputs.node_role_arn
  kms_key_arn        = data.terraform_remote_state.security.outputs.kms_key_arn
  private_subnet_ids = data.terraform_remote_state.network.outputs.private_subnet_ids

  cluster_addons = {
    coredns = {
      resolve_conflicts_on_create = "OVERWRITE"
      resolve_conflicts_on_update = "OVERWRITE"
    }
    kube-proxy = {
      resolve_conflicts_on_create = "OVERWRITE"
      resolve_conflicts_on_update = "OVERWRITE"
    }
    vpc-cni = {
      resolve_conflicts_on_create = "OVERWRITE"
      resolve_conflicts_on_update = "OVERWRITE"
    }
    aws-ebs-csi-driver = {
      resolve_conflicts_on_create = "OVERWRITE"
      resolve_conflicts_on_update = "OVERWRITE"
    }
  }

  access_entries = {
    platform-admin = {
      principal_arn     = "arn:aws:iam::111122223333:role/stage-platform-admin"
      policy_arn        = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
      access_scope_type = "cluster"
    }
  }

  pod_identity_associations = {
    ebs-csi = {
      namespace       = "kube-system"
      service_account = "ebs-csi-controller-sa"
      role_arn        = data.terraform_remote_state.security.outputs.ebs_csi_pod_identity_role_arn
    }
  }

  tags = {
    environment = "stage"
    managed_by  = "terraform"
    stack       = "eks"
  }
}

module "irsa" {
  source = "../../../../modules/irsa"

  name_prefix     = "stage-platform"
  oidc_issuer_url = module.eks.cluster_oidc_issuer_url

  tags = {
    environment = "stage"
    managed_by  = "terraform"
    stack       = "eks"
  }
}

output "cluster_name" {
  value = module.eks.cluster_name
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "alb_controller_irsa_role_arn" {
  value = module.irsa.alb_controller_role_arn
}
