output "bastion_public_ip" {
  description = "Public IP of bastion host"
  value       = module.bastion.bastion_public_ip
}

output "private_instance_ips" {
  description = "Private IPs of instances"
  value       = module.private_instance.private_instance_ips
}
