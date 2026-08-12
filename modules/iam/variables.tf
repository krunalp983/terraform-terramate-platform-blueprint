variable "name_prefix" {
  type        = string
  description = "Prefix used for naming IAM resources."
}

variable "cluster_role_policy_arns" {
  type        = list(string)
  description = "Managed policy ARNs attached to EKS cluster role."
  default = [
    "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  ]
}

variable "node_role_policy_arns" {
  type        = list(string)
  description = "Managed policy ARNs attached to EKS node role."
  default = [
    "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy",
    "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly",
    "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  ]
}

variable "create_ebs_csi_pod_identity_role" {
  type        = bool
  description = "Whether to create a Pod Identity role for the EBS CSI driver."
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Common tags."
  default     = {}
}
