
#!/bin/bash
set -Eeuo pipefail

LOG_FILE="/var/log/ec2-bootstrap.log"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "Starting EC2 bootstrap..."

# Update system packages
apt-get update -y

# Install required packages
apt-get install -y docker.io awscli snapd curl

# Enable and start Docker
systemctl enable --now docker

# Install SSM Agent if not already installed
if ! snap list amazon-ssm-agent >/dev/null 2>&1; then
    snap install amazon-ssm-agent --classic
fi

# Enable and start SSM Agent
systemctl enable --now snap.amazon-ssm-agent.amazon-ssm-agent.service

# Verify installations
echo "Docker version:"
docker --version

echo "AWS CLI version:"
aws --version

echo "Docker service:"
systemctl is-active docker

echo "SSM Agent service:"
systemctl is-active snap.amazon-ssm-agent.amazon-ssm-agent.service

echo "EC2 bootstrap completed successfully."
