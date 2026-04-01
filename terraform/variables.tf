variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "ami_id" {
  description = "AMI ID from Packer"
  type        = string
}

variable "ssh_key_path" {
  description = "Path to SSH private key"
  type        = string
}

variable "my_ip" {
  description = "Your IP for SSH access to bastion"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "num_private_instances" {
  description = "Number of private instances"
  type        = number
  default     = 6
}

variable "monitoring_ebs_size" {
  description = "EBS size for Prometheus (GB)"
  type        = number
  default     = 20
}

variable "availability_zone" {
  description = "Availability zone for monitoring instance"
  type        = string
  default     = "us-east-1a"
}
