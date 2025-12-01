# 1. Call VPC Module
module "vpc" {
  source       = "./modules/vpc"
  vpc_cidr     = var.vpc_cidr
  in_subnet_cidr = var.in_subnet_cidr
  aws_az       = var.aws_az
}

# 2. Call Security Group Module
module "sg" {
  source = "./modules/security_group"
  vpc_id = module.vpc.vpc_id # Get VPC ID from the VPC module
}

# 3. Call EC2 Module
module "instances" {
  source            = "./modules/ec2"
  instance_type     = var.instance_type
  key_pair_name     = var.key_pair_name
  ami_id            = data.aws_ami.amazon_linux.id
  subnet_id         = module.vpc.public_subnet_id # Get Subnet ID from the VPC module
  security_group_id = module.sg.security_group_id  # Get SG ID from the SG module
}

# Data source for the latest Amazon Linux AMI (Keep in root for simplicity)
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# Provider (move provider config here)
provider "aws" {
  region = var.aws_region
}
