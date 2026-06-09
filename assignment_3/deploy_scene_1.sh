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

# Check if Microsoft.Storage provider is registered
registration_state=$(az provider show --namespace "Microsoft.Storage" --query "registrationState" -o tsv)

if [[ "$registration_state" != "Registered" ]]; then
    echo "Registering Microsoft.Storage provider..."
    az provider register --namespace "Microsoft.Storage" --wait
fi

# Check if storage account name is available, generate a unique one if not
name_available=$(az storage account check-name --name "$STORAGE_NAME" --query "nameAvailable" -o tsv)

if [[ "$name_available" != "true" ]]; then
    echo "Storage account name '$STORAGE_NAME' is not available. Generating a unique name..."
    STORAGE_NAME="${STORAGE_NAME}$(date +%s)"
    echo "Trying with storage account name: $STORAGE_NAME"

    name_available=$(az storage account check-name --name "$STORAGE_NAME" --query "nameAvailable" -o tsv)

    if [[ "$name_available" != "true" ]]; then
        echo "Generated storage account name '$STORAGE_NAME' is also not available. Please choose a different base name."
        exit 1
    fi
fi

# Create storage account
echo "Creating storage account for Management"
az storage account create \
    --name "$STORAGE_NAME" \
    --resource-group "$RESOURCE_GROUP" \
    --location "$LOCATION" \
    --sku "$SKU"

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