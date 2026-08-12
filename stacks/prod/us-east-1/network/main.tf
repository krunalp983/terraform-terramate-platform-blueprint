terraform {
  required_version = ">= 1.6.0"
}

provider "aws" {
  region = "us-east-1"
}

module "network" {
  source = "../../../../modules/network"

  name_prefix          = "prod-platform"
  vpc_cidr             = "10.30.0.0/16"
  public_subnet_cidrs  = ["10.30.101.0/24", "10.30.102.0/24"]
  private_subnet_cidrs = ["10.30.1.0/24", "10.30.2.0/24"]
  azs                  = ["us-east-1a", "us-east-1b"]

  tags = {
    environment = "prod"
    managed_by  = "terraform"
    stack       = "network"
  }
}

output "vpc_id" {
  value = module.network.vpc_id
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}
