resource "aws_security_group" "private_instance" {
  name        = "private-instance-sg"
  description = "Security group for private instances"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from bastion"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  ingress {
    description = "Node exporter from monitoring"
    from_port   = 9100
    to_port     = 9100
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "private-instance-sg"
  }
}

resource "aws_instance" "amazon" {
  count         = var.num_amazon
  ami           = var.amazon_ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_ids[count.index % length(var.subnet_ids)]
  key_name      = var.ssh_key_name

  vpc_security_group_ids = [aws_security_group.private_instance.id]

  tags = {
    Name = "private-instance-amazon-${count.index + 1}"
    OS   = "amazon"
    Type = "private-instance"
  }
}

resource "aws_instance" "ubuntu" {
  count         = var.num_ubuntu
  ami           = var.ubuntu_ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_ids[count.index % length(var.subnet_ids)]
  key_name      = var.ssh_key_name

  vpc_security_group_ids = [aws_security_group.private_instance.id]

  tags = {
    Name = "private-instance-ubuntu-${count.index + 1}"
    OS   = "ubuntu"
    Type = "private-instance"
  }
}
