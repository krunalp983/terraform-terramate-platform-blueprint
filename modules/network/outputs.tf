output "vpc_id" {
  value       = aws_vpc.this.id
  description = "VPC ID."
}

output "private_subnet_ids" {
  value       = aws_subnet.private[*].id
  description = "Private subnet IDs."
}

output "public_subnet_ids" {
  value       = aws_subnet.public[*].id
  description = "Public subnet IDs."
}

output "private_route_table_id" {
  value       = aws_route_table.private.id
  description = "Private route table ID."
}

output "public_route_table_id" {
  value       = length(aws_route_table.public) > 0 ? aws_route_table.public[0].id : null
  description = "Public route table ID when public subnets are configured."
}
