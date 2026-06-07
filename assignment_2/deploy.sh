#!/bin/bash

if ! az account show &>/dev/null; then
    echo "Not logged in. Run 'az login' first."
    exit 1
fi

read -p "Enter Project Name: " ProjectName

if [[ "$ProjectName" == '' ]]; then
    echo "Project Name cannot be empty."
    exit 1
fi

# Create resource groups
echo "Creating resource groups for $ProjectName"
az group create \
    --name "$ProjectName-RG-Dev" \
    --location "eastus"

az group create \
    --name "$ProjectName-RG-Test" \
    --location "eastus"

az group create \
    --name "$ProjectName-RG-UAT" \
    --location "eastus"

az group create \
    --name "$ProjectName-RG-Production" \
    --location "eastus"

echo "Resource groups created successfully."