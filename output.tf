output "ansible_controller_private_ip" {
  description = "Private IP of the Ansible Controller"
  value       = module.instances.ansible_controller_private_ip
}

output "jenkins_master_private_ip" {
  description = "Private IP of the Jenkins Master"
  value       = module.instances.jenkins_master_private_ip
}

output "jenkins_agent_private_ip" {
  description = "Private IP of the Jenkins Agent"
  value       = module.instances.jenkins_agent_private_ip
}

output "jenkins_master_public_ip" {
  description = "Public IP of the Jenkins Master (for initial access)"
  value       = module.instances.jenkins_master_public_ip
}
