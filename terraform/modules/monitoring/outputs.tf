output "instance_id" {
  description = "Monitoring instance ID"
  value       = aws_instance.monitoring.id
}

output "instance_private_ip" {
  description = "Monitoring instance private IP"
  value       = aws_instance.monitoring.private_ip
}

output "grafana_url" {
  description = "Grafana URL (access via bastion tunnel)"
  value       = "http://${aws_instance.monitoring.private_ip}:3000"
}

output "prometheus_url" {
  description = "Prometheus URL (access via bastion tunnel)"
  value       = "http://${aws_instance.monitoring.private_ip}:9090"
}

output "security_group_id" {
  description = "Monitoring security group ID"
  value       = aws_security_group.monitoring.id
}