output "instance_private_ip" {
  description = "Ansible controller private IP"
  value       = aws_instance.ansible.private_ip
}
