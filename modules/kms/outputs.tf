output "key_arn" {
  value       = aws_kms_key.eks.arn
  description = "KMS key ARN for EKS secrets encryption."
}
