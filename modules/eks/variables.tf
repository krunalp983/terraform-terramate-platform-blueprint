variable "name_prefix" {
  type        = string
  description = "Prefix used for naming resources."
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version for the EKS cluster."
  default     = "1.30"
}

variable "endpoint_private_access" {
  type        = bool
  description = "Whether the EKS API endpoint is reachable privately."
  default     = true
}

variable "endpoint_public_access" {
  type        = bool
  description = "Whether the EKS API endpoint is reachable publicly."
  default     = false
}

variable "enabled_cluster_log_types" {
  type        = list(string)
  description = "Control plane log types enabled for CloudWatch Logs."
  default     = ["api", "audit", "authenticator"]
}

variable "cluster_role_arn" {
  type        = string
  description = "IAM role ARN for the EKS control plane."
}

variable "node_role_arn" {
  type        = string
  description = "IAM role ARN for worker nodes."
}

variable "kms_key_arn" {
  type        = string
  description = "KMS key ARN used to encrypt Kubernetes secrets."
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs used by EKS."
}

variable "node_instance_types" {
  type        = list(string)
  description = "EC2 instance types for the managed node group."
  default     = ["t3.medium"]
}

variable "node_ami_type" {
  type        = string
  description = "AMI type for the node group."
  default     = "AL2_x86_64"
}

variable "node_capacity_type" {
  type        = string
  description = "Capacity type for managed node groups (ON_DEMAND or SPOT)."
  default     = "ON_DEMAND"
}

variable "node_desired_size" {
  type        = number
  default     = 2
  description = "Desired node group size."
}

variable "node_min_size" {
  type        = number
  default     = 1
  description = "Minimum node group size."
}

variable "node_max_size" {
  type        = number
  default     = 4
  description = "Maximum node group size."
}

variable "node_update_max_unavailable" {
  type        = number
  description = "Maximum number of unavailable nodes during managed node group updates."
  default     = 1
}

variable "cluster_addons" {
  type = map(object({
    version                     = optional(string)
    resolve_conflicts_on_create = optional(string, "OVERWRITE")
    resolve_conflicts_on_update = optional(string, "OVERWRITE")
  }))
  description = "EKS managed add-ons to install or update."
  default = {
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
}

variable "access_entries" {
  type = map(object({
    principal_arn           = string
    kubernetes_groups       = optional(list(string), [])
    type                    = optional(string, "STANDARD")
    policy_arn              = optional(string)
    access_scope_type       = optional(string, "cluster")
    access_scope_namespaces = optional(list(string))
  }))
  description = "EKS access entries for IAM principals."
  default     = {}
}

variable "pod_identity_associations" {
  type = map(object({
    namespace       = string
    service_account = string
    role_arn        = string
  }))
  description = "Pod Identity associations bound to IAM roles."
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "Common tags."
  default     = {}
}
