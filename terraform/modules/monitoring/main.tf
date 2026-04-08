resource "aws_security_group" "monitoring" {
  name        = "monitoring-sg"
  description = "Security group for Prometheus/Grafana"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from bastion"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  ingress {
    description = "Prometheus from VPC"
    from_port   = 9090
    to_port     = 9090
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  ingress {
    description = "Grafana from VPC"
    from_port   = 3000
    to_port     = 3000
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
    Name = "monitoring-sg"
  }
}

resource "aws_instance" "monitoring" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.ssh_key_name

  vpc_security_group_ids = [aws_security_group.monitoring.id]

  user_data = <<-EOF
              #!/bin/bash
              set -e

              # Wait for network to be ready
              sleep 60

              retry() {
                local attempts="$1"
                local delay="$2"
                shift 2

                local count=1
                until "$@"; do
                  if [ "$count" -ge "$attempts" ]; then
                    echo "Command failed after $attempts attempts: $*"
                    return 1
                  fi

                  echo "Command failed. Retrying in $delay s... (attempt $count/$attempts)"
                  count=$((count + 1))
                  sleep "$delay"
                done
              }

              compose() {
                if docker compose version > /dev/null 2>&1; then
                  docker compose "$@"
                else
                  docker-compose "$@"
                fi
              }

              # Docker is already installed via Packer - just start it
              sudo systemctl start docker
              sudo systemctl enable docker

              # Create directories
              sudo mkdir -p /mnt/prometheus/data
              sudo chmod 777 /mnt/prometheus/data
              sudo mkdir -p /opt/grafana/provisioning/datasources

              # Create docker-compose.yml
              sudo tee /opt/docker-compose.yml > /dev/null <<'COMPOSE'
services:
  prometheus:
    image: prom/prometheus:latest
    container_name: prometheus
    ports:
      - "9090:9090"
    volumes:
      - /mnt/prometheus/data:/prometheus
      - /opt/prometheus.yml:/etc/prometheus/prometheus.yml
    command:
      - '--config.file=/etc/prometheus/prometheus.yml'
      - '--storage.tsdb.path=/prometheus'
      - '--storage.tsdb.retention.time=30d'
    restart: unless-stopped

  grafana:
    image: grafana/grafana:latest
    container_name: grafana
    ports:
      - "3000:3000"
    environment:
      - GF_SECURITY_ADMIN_PASSWORD=admin
      - GF_USERS_ALLOW_SIGN_UP=false
    volumes:
      - grafana-data:/var/lib/grafana
      - /opt/grafana/provisioning:/etc/grafana/provisioning
    depends_on:
      - prometheus
    restart: unless-stopped

volumes:
  grafana-data:
COMPOSE

              # Create Grafana datasource config
              sudo tee /opt/grafana/provisioning/datasources/prometheus.yml > /dev/null <<'DS'
apiVersion: 1
datasources:
  - name: Prometheus
    type: prometheus
    access: proxy
    url: http://prometheus:9090
    isDefault: true
DS

              # Create prometheus.yml
              sudo tee /opt/prometheus.yml > /dev/null <<PROM
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: 'prometheus'
    static_configs:
      - targets: ['localhost:9090']

  - job_name: 'node-exporter'
    static_configs:
      - targets: ${jsonencode(formatlist("%s:9100", var.private_instance_ips))}
PROM

              # Start containers with retries for transient registry/network issues
              cd /opt
              retry 5 15 compose pull
              retry 5 15 compose up -d
              EOF

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name = "monitoring"
  }
}
