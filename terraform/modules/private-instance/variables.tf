variable "amazon_ami_id" {
  description = "AMI ID for Amazon Linux instances"
  type        = string
}

variable "ubuntu_ami_id" {
  description = "AMI ID for Ubuntu instances"
  type        = string
}

variable "num_amazon" {
  description = "Number of Amazon Linux instances"
  type        = number
  default     = 3
}

variable "num_ubuntu" {
  description = "Number of Ubuntu instances"
  type        = number
  default     = 3
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "subnet_ids" {
  description = "Private subnet IDs"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "ssh_key_name" {
  description = "SSH key name"
  type        = string
}
