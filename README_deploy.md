# NoiseMap - Azure VM + Docker Deployment Guide

## Overview
This guide explains how to provision an Azure VM, install Docker, deploy the NoiseMap application using Docker Compose, and produce evidences required by the assignment (including deletion of the resource group).

## 1) Provision VM (Azure CLI)
Run locally (replace parameters as needed):
```bash
bash provision_vm_azure.sh rg-noisemap-sprint eastus vm-noisemap azureuser
```

Get public IP and SSH:
```bash
az vm show -d -g rg-noisemap-sprint -n vm-noisemap --query publicIps -o tsv
ssh azureuser@<PUBLIC_IP>
```

## 2) Setup VM (on the VM, run as sudo user)
Upload `setup_vm_deploy.sh` and run:
```bash
sudo bash setup_vm_deploy.sh deploy
# Logout and login as deploy (or: su - deploy)
```

Clone repository into `/home/deploy/noisemap`:
```bash
git clone https://github.com/SEU_USUARIO/SUA_REPO.git /home/deploy/noisemap
cd /home/deploy/noisemap
```

## 3) Start services
As `deploy` user:
```bash
docker compose up -d --build
docker ps
curl http://localhost:8080/api/medicoes
# cAdvisor: http://<VM_IP>:8081
```

## 4) Enable service at boot (requires sudo)
Upload `noisemap.service` to `/etc/systemd/system/noisemap.service`, then:
```bash
sudo systemctl daemon-reload
sudo systemctl enable noisemap.service
sudo systemctl start noisemap.service
sudo systemctl status noisemap.service
```

## 5) Evidence of deletion of resource group (from local workstation)
```bash
az group delete -n rg-noisemap-sprint --yes --no-wait > deletion_output.txt 2>&1
az group exists -n rg-noisemap-sprint > deletion_exist.txt 2>&1
```

Include `deletion_output.txt` and `deletion_exist.txt` in your final ZIP for grading.
