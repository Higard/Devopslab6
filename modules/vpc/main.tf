# Define VPC
resource "aws_vpc" "cicd_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "CICD-Pipeline-VPC"
  }
}

# Define Public Subnet
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.cicd_vpc.id
  cidr_block              = var.in_subnet_cidr
  map_public_ip_on_launch = true
  availability_zone       = var.aws_az
  tags = {
    Name = "Public-Subnet"
  }
}

# Define Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.cicd_vpc.id
  tags = {
    Name = "CICD-IGW"
  }
}

# Define Route Table and Route
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.cicd_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name = "Public-RT"
  }
}

# Associate Route Table with Subnet
resource "aws_route_table_association" "public_rt_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}
