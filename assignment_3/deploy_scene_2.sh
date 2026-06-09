#!/bin/bash

set -e

if ! az account show &>/dev/null; then
    echo "Not logged in. Run 'az login' first."
    exit 1
fi

# Initialize default department resource groups and ensure they exist
initial_departments=(
    "Admissions Department"
    "Finance Department"
    "Library Department"
    "E-Learning Department"
)

sanitize_name() {
    # convert to lowercase, replace non-alphanum groups with '-', strip leading/trailing '-'
    echo "$1" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g' | sed -E 's/^-|-$//g'
}

echo "Ensuring default department resource groups exist..."

for dept in "${initial_departments[@]}"; do
    short=$(sanitize_name "$dept")
    rg_name="${short}-RG"
    if az group show --name "$rg_name" &>/dev/null; then
        echo "Resource group '$rg_name' already exists. Skipping."
    else
        echo "Creating resource group '$rg_name' for department '$dept'..."
        az group create --name "$rg_name" --location "eastus" --tags Department="$dept" &>/dev/null \
            && echo "Created '$rg_name'." || echo "Failed to create '$rg_name'."
    fi
done

# Allow the user to create additional department RGs interactively
read -p "Do you want to create additional department resource groups now? (y/N): " create_more
create_more=$(sanitize_name "$create_more")

if [[ "$create_more" == "y" || "$create_more" == "yes" ]]; then
    while true; do
        read -p "Enter additional department name (leave empty to finish): " extra_dept
        if [[ "$extra_dept" = "" ]]; then
            break
        fi
        short=$(sanitize_name "$extra_dept")
        rg_name="${short}-RG"
        if az group show --name "$rg_name" &>/dev/null; then
            echo "Resource group '$rg_name' already exists. Skipping."
        else
            echo "Creating resource group '$rg_name' for department '$extra_dept'..."
            az group create --name "$rg_name" --location "eastus" --tags Department="$extra_dept" &>/dev/null \
                && echo "Created '$rg_name'." || echo "Failed to create '$rg_name'."
        fi
    done
fi



echo "Resource groups created successfully."