# Packer and Terraform

Creates a custom AWS AMI with Docker using Packer.

## Prerequisites

- AWS credentials configured
- Packer installed
- SSH key: `labsuser.pem` in project root

## Build the AMI

```bash
cd packer
packer build -var-file=variables.json amazon-linux-docker.json
```

Save the AMI ID from the output.

## Customization

Edit `packer/variables.json`:

| Variable         | Description           |
| ---------------- | --------------------- |
| `aws_region`     | AWS region            |
| `ssh_public_key` | Path to SSH key (PEM) |
| `ami_name`       | AMI name              |
| `instance_type`  | Instance type         |

## Connecting to Instances

SSH using the PEM key:

```bash
ssh -i ../labsuser.pem ec2-user@<instance-ip>
```
