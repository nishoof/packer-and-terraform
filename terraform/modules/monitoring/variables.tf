variable "ami_id" {
  description = "AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Private subnet ID"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "ssh_key_name" {
  description = "SSH key name"
  type        = string
}

variable "ebs_volume_size" {
  description = "EBS volume size for Prometheus data (GB)"
  type        = number
  default     = 20
}

variable "availability_zone" {
  description = "Availability zone for EBS volume"
  type        = string
  default     = "us-east-1a"
}

variable "private_instance_ips" {
  description = "Private instance IPs for node_exporter scraping"
  type        = list(string)
  default     = []
}