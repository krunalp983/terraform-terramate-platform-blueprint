output "oidc_provider_arn" {
  value       = aws_iam_openid_connect_provider.this.arn
  description = "OIDC provider ARN associated with the EKS cluster."
}

output "alb_controller_role_arn" {
  value       = var.create_alb_controller_role ? aws_iam_role.alb_controller[0].arn : null
  description = "IRSA role ARN for AWS Load Balancer Controller."
}
