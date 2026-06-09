#!/bin/bash

set -e

# configure Azure CLI
RESOURCE_GROUP="Management-RG"
LOCATION="eastus"
STORAGE_NAME="techcrushmanagementstg"
VNET_NAME="Management-VNet"
SKU="Standard_LRS"

if ! az account show &>/dev/null; then
    echo "Not logged in. Run 'az login' first."
    exit 1
fi

# Create resource groups
echo "Creating resource groups for Management"
az group create \
    --name "$RESOURCE_GROUP" \
    --location "$LOCATION"

# Create storage account
echo "Creating storage account for Management"
az storage account create \
    --name "$STORAGE_NAME" \
    --resource-group "$RESOURCE_GROUP" \
    --location "$LOCATION" \
    --sku "$SKU" \
    --subscription "a154f925-0d3e-4394-830e-6c2f4298c5e5"

# Create virtual network
echo "Creating virtual network for Management"
az network vnet create \
    --name "$VNET_NAME" \
    --resource-group "$RESOURCE_GROUP" \
    --location "$LOCATION" \
    --address-prefix "10.0.0.0/16"

echo "$RESOURCE_GROUP created successfully."
echo "$STORAGE_NAME created successfully."
echo "$VNET_NAME created successfully."