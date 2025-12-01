# 1. Ansible Controller Instance
resource "aws_instance" "ansible_controller" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_pair_name
  vpc_security_group_ids = [var.security_group_id]
  associate_public_ip_address = true
  tags = {
    Name = "Ansible-Controller"
  }
}

# 2. Jenkins Master Instance
resource "aws_instance" "jenkins_master" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_pair_name
  vpc_security_group_ids = [var.security_group_id]
  associate_public_ip_address = true
  tags = {
    Name = "Jenkins-Master"
  }
}

# 3. Jenkins Agent Instance (The Maven Build Server)
resource "aws_instance" "jenkins_agent" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_pair_name
  vpc_security_group_ids = [var.security_group_id]
  associate_public_ip_address = true
  tags = {
    Name = "Jenkins-Agent"
  }
}
