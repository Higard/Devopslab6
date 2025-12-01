output "ansible_controller_private_ip" {
  value = aws_instance.ansible_controller.private_ip
}

output "jenkins_master_private_ip" {
  value = aws_instance.jenkins_master.private_ip
}

output "jenkins_agent_private_ip" {
  value = aws_instance.jenkins_agent.private_ip
}

output "jenkins_master_public_ip" {
  value = aws_instance.jenkins_master.public_ip
}
