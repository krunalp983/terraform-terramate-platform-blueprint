variable "name_prefix" {
  type        = string
  description = "Prefix used for naming KMS resources."
}

variable "eks_principal_arns" {
  type        = list(string)
  description = "IAM principal ARNs that require encryption/decryption access for EKS secrets."
}

variable "deletion_window_in_days" {
  type        = number
  description = "KMS key deletion window in days."
  default     = 30
}

variable "tags" {
  type        = map(string)
  description = "Common tags."
  default     = {}
}
