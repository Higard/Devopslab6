variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "aws_az" {
  description = "The Availability Zone for the subnet"
  type        = string
  default     = "us-east-1a"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "in_subnet_cidr" {
  description = "The CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "The EC2 instance type for all nodes"
  type        = string
  default     = "t2.micro"
}

variable "key_pair_name" {
  description = "The name of the existing AWS Key Pair for SSH access"
  type        = string
}
