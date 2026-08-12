variable "name_prefix" {
  type        = string
  description = "Prefix used for naming IAM resources."
}

variable "oidc_issuer_url" {
  type        = string
  description = "EKS OIDC issuer URL."
}

variable "create_alb_controller_role" {
  type        = bool
  description = "Whether to create AWS Load Balancer Controller IRSA role and policy."
  default     = true
}

variable "alb_controller_namespace" {
  type        = string
  description = "Namespace where AWS Load Balancer Controller service account runs."
  default     = "kube-system"
}

variable "alb_controller_service_account" {
  type        = string
  description = "Service account name for AWS Load Balancer Controller."
  default     = "aws-load-balancer-controller"
}

variable "tags" {
  type        = map(string)
  description = "Common tags."
  default     = {}
}
