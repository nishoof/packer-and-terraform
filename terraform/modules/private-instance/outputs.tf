output "private_instance_ips" {
  value = concat(aws_instance.amazon[*].private_ip, aws_instance.ubuntu[*].private_ip)
}

output "amazon_ips" {
  value = aws_instance.amazon[*].private_ip
}

output "ubuntu_ips" {
  value = aws_instance.ubuntu[*].private_ip
}

output "security_group_id" {
  value = aws_security_group.private_instance.id
}
