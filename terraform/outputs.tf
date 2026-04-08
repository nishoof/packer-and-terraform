output "bastion_public_ip" {
  description = "Public IP of bastion host"
  value       = module.bastion.bastion_public_ip
}

output "private_instance_ips" {
  description = "Private IPs of instances"
  value       = module.private_instance.private_instance_ips
}

output "monitoring_private_ip" {
  description = "Monitoring instance private IP"
  value       = module.monitoring.instance_private_ip
}

output "grafana_url" {
  description = "Grafana URL (access via bastion tunnel: ssh -L 3000:<private_ip>:3000 user@bastion)"
  value       = module.monitoring.grafana_url
}

output "prometheus_url" {
  description = "Prometheus URL (access via bastion tunnel: ssh -L 9090:<private_ip>:9090 user@bastion)"
  value       = module.monitoring.prometheus_url
}

output "ansible_controller_private_ip" {
  description = "Ansible controller private IP"
  value       = module.ansible_controller.instance_private_ip
}
