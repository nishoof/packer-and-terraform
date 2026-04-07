# Packer and Terraform

Creates a custom AWS AMI with Docker using Packer, then provisions AWS infrastructure with Terraform.

## Prerequisites

- AWS credentials configured
- Packer installed
- Terraform installed
- SSH key: `labsuser.pem` in project root (chmod 400 labsuser.pem)

## Packer - Build the AMI

```bash
cd packer
packer build -var-file=variables.json amazon-linux-docker.json
```

Update `terraform/terraform.tfvars` with the AMI ID from the output.

## Terraform - Provision Infrastructure

Update your ip in terraform/terraform.tfvars

```bash
cd terraform
terraform init
terraform apply
```

Note the `bastion_public_ip` and `private_instance_ips` from the output.

---

## SSH: Connecting to Private Instances

### SSH Agent Setup (one time per terminal session)

```bash
ssh-add -k labsuser.pem
```

### From your machine to bastion

```bash
ssh -A -i labsuser.pem ec2-user@<bastion-public-ip>
```

### From bastion to private instances

```bash
ssh ec2-user@<private-instance-ip>
```

The `-A` flag enables agent forwarding - your key stays on your machine only.

The private instances are in private subnets with no public IP - they can only be reached from the bastion.

## Screenshots

### Packer

packer build
<img width="2056" height="1289" alt="packer build" src="https://github.com/user-attachments/assets/a4d0c221-a4fe-466f-b712-0eaea8497338" />

AMIs in AWS Console
<img width="2056" height="413" alt="amis in aws" src="https://github.com/user-attachments/assets/754124de-f8ed-4b85-bdf9-82e50afe8fe1" />

### Terraform

terraform apply
<img width="2056" height="1289" alt="terraform apply" src="https://github.com/user-attachments/assets/30d99486-9ce6-49ec-9c2b-214cb1369a34" />

EC2s in AWS Console
<img width="2056" height="557" alt="ec2s in aws" src="https://github.com/user-attachments/assets/2164ff8e-7c49-4c54-81ca-3705d8ca4368" />

Security Groups in AWS Console
<img width="2056" height="265" alt="sgs in aws" src="https://github.com/user-attachments/assets/e0fdd0e9-ce3a-4f71-b5d4-99eb56dd7657" />

### SSH

SSH
<img width="1056" height="765" alt="ssh" src="https://github.com/user-attachments/assets/7b6d41e7-9805-4d76-be60-669792a515c1" />

---

## Prometheus & Grafana Monitoring

The infrastructure includes a monitoring instance with:
- **Prometheus** (port 9090) - metrics collection
- **Grafana** (port 3000) - visualization (admin/admin)
- **node_exporter** - pre-installed on all instances via Packer AMI

### Access via SSH Tunnel

```bash
# Get monitoring instance IP from Terraform output
terraform output monitoring_private_ip

# Create SSH tunnel through bastion
ssh -i labsuser.pem -L 3000:<monitoring-ip>:3000 -L 9090:<monitoring-ip>:9090 ec2-user@<bastion-public-ip>
```

Then open in browser:
- **Grafana**: http://localhost:3000 (default: admin/admin)
- **Prometheus**: http://localhost:9090

### What's Monitored

- 6 private instances (node_exporter on port 9100)
- Monitoring instance itself
- Prometheus health

### Grafana Dashboards

Import the official Node Exporter dashboard:
1. Go to Grafana → Dashboards → Import
2. Use dashboard ID: `1860` (Node Exporter Full)
3. Select Prometheus datasource
