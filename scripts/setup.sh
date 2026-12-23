
#!/bin/bash

# Exit if any command fails
set -euo pipefail

LOG_FILE="/var/log/devops-setup.log"

# Log output to file and terminal
exec > >(tee -a "$LOG_FILE") 2>&1

echo "=================================="
echo "Starting DevOps Tools Installation"
echo "=================================="

# Check root permissions
if [[ "$EUID" -ne 0 ]]; then
    echo "Please run this script using sudo."
    exit 1
fi

# Check Ubuntu OS
if ! grep -q "Ubuntu" /etc/os-release; then
    echo "This script supports Ubuntu only."
    exit 1
fi

echo "Updating package repositories..."
apt-get update -y

echo "Installing essential utilities..."
apt-get install -y git curl wget unzip gnupg software-properties-common

# Install Terraform
if ! command -v terraform >/dev/null 2>&1; then
    echo "Installing Terraform..."

    install -m 0755 -d /etc/apt/keyrings

    curl -fsSL https://apt.releases.hashicorp.com/gpg \
      | gpg --dearmor --yes -o /etc/apt/keyrings/hashicorp-archive-keyring.gpg

    chmod 0644 /etc/apt/keyrings/hashicorp-archive-keyring.gpg

    echo "deb [signed-by=/etc/apt/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo "$VERSION_CODENAME") main" \
      > /etc/apt/sources.list.d/hashicorp.list

    apt-get update -y
    apt-get install -y terraform
else
    echo "Terraform is already installed."
fi

# Install AWS CLI v2
if ! command -v aws >/dev/null 2>&1; then
    echo "Installing AWS CLI v2..."

    cd /tmp
    curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
      -o "awscliv2.zip"

    unzip -q -o awscliv2.zip

    ./aws/install
    rm -rf aws awscliv2.zip
else
    echo "AWS CLI is already installed."
fi

echo "=================================="
echo "Installation completed!"
echo "=================================="

echo "Git version:"
git --version

echo "Terraform version:"
terraform version

echo "AWS CLI version:"
aws --version

echo "Setup completed successfully."
