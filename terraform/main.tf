terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source = "./modules/vpc"

  availability_zones = ["${var.aws_region}a", "${var.aws_region}b"]
}

module "bastion" {
  source = "./modules/bastion"

  ami_id        = var.amazon_ami_id
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_ids[0]
  vpc_id        = module.vpc.vpc_id
  ssh_key_name  = var.ssh_key_path
  my_ip         = var.my_ip
}

module "private_instance" {
  source = "./modules/private-instance"

  amazon_ami_id = var.amazon_ami_id
  ubuntu_ami_id = var.ubuntu_ami_id
  num_amazon    = var.num_amazon
  num_ubuntu    = var.num_ubuntu
  instance_type = var.instance_type
  subnet_ids    = module.vpc.private_subnet_ids
  vpc_id        = module.vpc.vpc_id
  ssh_key_name  = var.ssh_key_path
}

module "monitoring" {
  source = "./modules/monitoring"

  ami_id               = var.amazon_ami_id
  instance_type        = var.instance_type
  subnet_id            = module.vpc.private_subnet_ids[0]
  vpc_id               = module.vpc.vpc_id
  ssh_key_name         = var.ssh_key_path
  private_instance_ips = module.private_instance.private_instance_ips
}

module "ansible_controller" {
  source = "./modules/ansible-controller"

  ami_id            = var.ubuntu_ami_id
  instance_type     = var.instance_type
  subnet_id         = module.vpc.private_subnet_ids[0]
  ssh_key_name      = var.ssh_key_path
  security_group_id = module.private_instance.security_group_id
  repo_url          = var.repo_url
  repo_branch       = var.repo_branch
}
