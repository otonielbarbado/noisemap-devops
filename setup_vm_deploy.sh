#!/bin/bash
# setup_vm_deploy.sh
DEPLOY_USER=${1:-deploy}
PROJECT_DIR="/home/${DEPLOY_USER}/noisemap"
if ! id -u "$DEPLOY_USER" >/dev/null 2>&1; then
  sudo adduser --disabled-password --gecos "" "$DEPLOY_USER"
fi
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
rm get-docker.sh
sudo apt-get update
sudo apt-get install -y docker-compose-plugin
sudo usermod -aG docker "$DEPLOY_USER"
sudo mkdir -p "$PROJECT_DIR"
sudo chown -R "$DEPLOY_USER":"$DEPLOY_USER" "$PROJECT_DIR"
echo "Setup complete. Logout and re-login as $DEPLOY_USER."
