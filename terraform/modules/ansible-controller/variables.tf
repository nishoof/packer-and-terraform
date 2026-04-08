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

variable "ssh_key_name" {
  description = "SSH key name"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID"
  type        = string
}

variable "repo_url" {
  description = "Git repository URL to clone on controller"
  type        = string
}

variable "repo_branch" {
  description = "Git branch to checkout on controller"
  type        = string
}
