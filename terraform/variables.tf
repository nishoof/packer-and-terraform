variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "amazon_ami_id" {
  description = "AMI ID from Packer (Amazon Linux)"
  type        = string
}

variable "ubuntu_ami_id" {
  description = "Ubuntu AMI ID from Packer (optional)"
  type        = string
  default     = ""
}

variable "num_amazon" {
  description = "Number of private instances using Amazon Linux AMI"
  type        = number
  default     = 3
}

variable "num_ubuntu" {
  description = "Number of private instances using Ubuntu AMI"
  type        = number
  default     = 3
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
