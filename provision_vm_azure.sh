#!/bin/bash
# provision_vm_azure.sh
# Usage: bash provision_vm_azure.sh <RESOURCE_GROUP> <LOCATION> <VM_NAME> <ADMIN_USER>
RG=${1:-rg-noisemap-sprint}
LOCATION=${2:-eastus}
VM_NAME=${3:-vm-noisemap}
ADMIN_USER=${4:-azureuser}
SSH_KEY="${HOME}/.ssh/id_rsa.pub"
az group create -n "$RG" -l "$LOCATION"
az vm create --resource-group "$RG" --name "$VM_NAME" --image UbuntuLTS --size Standard_B1s --admin-username "$ADMIN_USER" --ssh-key-values "$SSH_KEY" --output json
PUBLIC_IP=$(az vm show -d -g "$RG" -n "$VM_NAME" --query publicIps -o tsv)
echo "VM created. Public IP: $PUBLIC_IP"
echo "To SSH: ssh $ADMIN_USER@$PUBLIC_IP"
