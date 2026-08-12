variable "name_prefix" {
  type        = string
  description = "Prefix used for naming resources."
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR block."
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "Private subnet CIDRs."
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "Public subnet CIDRs used for ingress and NAT placement."
  default     = []
}

variable "azs" {
  type        = list(string)
  description = "Availability zones for private subnets."
}

variable "create_nat_gateway" {
  type        = bool
  description = "Whether to create a NAT gateway for private subnet egress."
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Common tags."
  default     = {}
}
