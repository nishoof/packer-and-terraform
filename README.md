# Packer and Terraform

Creates a custom AWS AMI with Docker using Packer, then provisions AWS infrastructure with Terraform.

## Prerequisites

- AWS credentials configured
- Packer installed
- Terraform installed
- SSH key: `labsuser.pem` in project root

## Packer - Build the AMI

```bash
cd packer
packer build -var-file=variables.json amazon-linux-docker.json
```

Update `terraform/terraform.tfvars` with the AMI ID from the output.

## Terraform - Provision Infrastructure

```bash
cd terraform
terraform init
terraform apply
```

Note the `bastion_public_ip` and `private_instance_ips` from the output.

---

## Connecting to Private Instances

From your machine to bastion:

```bash
ssh -i ../labsuser.pem ec2-user@<bastion-public-ip>
```

From bastion to private instances:

```bash
ssh -i ~/labsuser.pem ec2-user@<private-instance-ip>
```

The private instances are in private subnets with no public IP - they can only be reached from the bastion.
