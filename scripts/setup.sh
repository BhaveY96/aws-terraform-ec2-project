#!/bin/bash

set -Eeuo pipefail

LOG_FILE="/var/log/devops-setup.log"

# Check root privileges
if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Run this script using sudo."
    exit 1
fi

# Configure logging
touch "$LOG_FILE"
chmod 644 "$LOG_FILE"
exec > >(tee -a "$LOG_FILE") 2>&1

# Handle errors
trap 'echo "ERROR: Installation failed at line $LINENO. Check $LOG_FILE."' ERR

echo "======================================"
echo " DevOps Bootstrap Installation Started"
echo "======================================"

# Validate Ubuntu
source /etc/os-release

if [[ "$ID" != "ubuntu" ]]; then
    echo "ERROR: Ubuntu is required."
    exit 1
fi

echo "OS: $PRETTY_NAME"
echo "Architecture: $(uname -m)"

# Update package repositories
echo "Updating package repositories..."
apt-get update -y

# Install essential utilities
echo "Installing essential utilities..."
apt-get install -y git curl wget unzip gnupg

# Install Terraform
if ! command -v terraform >/dev/null 2>&1; then
    echo "Installing Terraform..."

    install -m 0755 -d /etc/apt/keyrings

    curl -fsSL https://apt.releases.hashicorp.com/gpg \
      | gpg --dearmor --yes \
      -o /etc/apt/keyrings/hashicorp-archive-keyring.gpg

    chmod 0644 /etc/apt/keyrings/hashicorp-archive-keyring.gpg

    echo "deb [signed-by=/etc/apt/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com ${VERSION_CODENAME} main" \
      > /etc/apt/sources.list.d/hashicorp.list

    apt-get update -y
    apt-get install -y terraform
else
    echo "Terraform already installed."
fi

# Install AWS CLI v2
if ! command -v aws >/dev/null 2>&1; then
    echo "Installing AWS CLI v2..."

    ARCH=$(uname -m)

    case "$ARCH" in
        x86_64)
            AWS_ARCH="x86_64"
            ;;
        aarch64|arm64)
            AWS_ARCH="aarch64"
            ;;
        *)
            echo "ERROR: Unsupported architecture: $ARCH"
            exit 1
            ;;
    esac

    cd /tmp

    curl -fsSL \
      "https://awscli.amazonaws.com/awscli-exe-linux-${AWS_ARCH}.zip" \
      -o awscliv2.zip

    unzip -q -o awscliv2.zip
    ./aws/install

    rm -rf aws awscliv2.zip
else
    echo "AWS CLI already installed."
fi

# Verify installations
echo ""
echo "========== Installation Verification =========="

git --version
terraform version
aws --version

echo ""
echo "======================================"
echo " Bootstrap Completed Successfully!"
echo " Log: $LOG_FILE"
echo "======================================"

