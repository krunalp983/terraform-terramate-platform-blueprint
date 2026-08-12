output "cluster_role_arn" {
  value       = aws_iam_role.eks_cluster.arn
  description = "IAM role ARN for EKS control plane."
}

output "node_role_arn" {
  value       = aws_iam_role.node_group.arn
  description = "IAM role ARN for EKS managed node groups."
}

output "ebs_csi_pod_identity_role_arn" {
  value       = var.create_ebs_csi_pod_identity_role ? aws_iam_role.ebs_csi_pod_identity[0].arn : null
  description = "IAM role ARN for EBS CSI Pod Identity."
}
