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

  aws_region         = var.aws_region
  availability_zones = ["${var.aws_region}a", "${var.aws_region}b"]
}

module "bastion" {
  source = "./modules/bastion"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_ids[0]
  vpc_id        = module.vpc.vpc_id
  ssh_key_name  = var.ssh_key_path
  my_ip         = var.my_ip
}

module "private_instance" {
  source = "./modules/private-instance"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_ids    = module.vpc.private_subnet_ids
  vpc_id        = module.vpc.vpc_id
  ssh_key_name  = var.ssh_key_path
  num_instances = var.num_private_instances
}

module "monitoring" {
  source = "./modules/monitoring"

  ami_id               = var.ami_id
  instance_type        = var.instance_type
  subnet_id            = module.vpc.private_subnet_ids[0]
  vpc_id               = module.vpc.vpc_id
  ssh_key_name         = var.ssh_key_path
  ebs_volume_size      = var.monitoring_ebs_size
  availability_zone    = var.availability_zone
  private_instance_ips = module.private_instance.private_instance_ips
}
