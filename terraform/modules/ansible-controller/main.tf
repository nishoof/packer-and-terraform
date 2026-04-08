resource "aws_instance" "ansible" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.ssh_key_name

  vpc_security_group_ids = [var.security_group_id]

  user_data = <<-EOF
              #!/bin/bash
              set -e
              export DEBIAN_FRONTEND=noninteractive
              apt update
              apt install -y software-properties-common git python3-pip
              add-apt-repository --yes --update ppa:ansible/ansible
              apt install -y ansible
              python3 -m pip install --upgrade boto3 botocore
              sudo -u ubuntu ansible-galaxy collection install amazon.aws
              sudo -u ubuntu git clone -b ${var.repo_branch} ${var.repo_url} /home/ubuntu/packer-and-terraform
              EOF

  tags = {
    Name = "ansible-controller"
    OS   = "ubuntu"
  }
}
