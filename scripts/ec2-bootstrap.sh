#!/bin/bash
set -Eeuo pipefail

LOG_FILE="/var/log/ec2-bootstrap.log"
exec > >(tee -a "$LOG_FILE") 2>&1

export DEBIAN_FRONTEND=noninteractive

echo "===== EC2 BOOTSTRAP STARTED ====="

# 1. Update Ubuntu repositories
apt-get update -y

# 2. Install Docker and dependencies
apt-get install -y docker.io curl unzip

# 3. Enable and start Docker
systemctl enable --now docker

# 4. Install AWS CLI v2
cd /tmp

curl -fsSL \
  "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
  -o awscliv2.zip

unzip -q -o awscliv2.zip

if command -v aws >/dev/null 2>&1; then
    ./aws/install --update
else
    ./aws/install
fi

# 5. Verify Docker
echo "===== DOCKER VERSION ====="
docker --version

echo "===== DOCKER SERVICE ====="
systemctl is-active docker

# 6. Verify AWS CLI
echo "===== AWS CLI VERSION ====="
aws --version

# 7. Verify SSM Agent
echo "===== SSM AGENT STATUS ====="

if systemctl list-unit-files | grep -q amazon-ssm-agent; then
    systemctl enable --now amazon-ssm-agent
elif snap list amazon-ssm-agent >/dev/null 2>&1; then
    systemctl enable --now snap.amazon-ssm-agent.amazon-ssm-agent.service
else
    echo "SSM Agent service not found. Check existing installation."
fi

echo "===== EC2 BOOTSTRAP COMPLETED SUCCESSFULLY ====="
