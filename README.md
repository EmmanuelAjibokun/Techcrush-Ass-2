# Techcrush-Assignments 2 & 3

## Assignment 2 — Azure resource group deployment script

This assignment provides a small Bash script that creates four Azure resource groups (Dev, Test, UAT, Production) for a named project.

Files
- `assignment_2/deploy.sh` — interactive script that prompts for a project name and creates resource groups named:
  - `<ProjectName>-RG-Dev`
  - `<ProjectName>-RG-Test`
  - `<ProjectName>-RG-UAT`
  - `<ProjectName>-RG-Production`

Prerequisites
- Azure CLI installed and on PATH (`az`).
- You must be logged in: `az login`.
- Sufficient permissions to create resource groups in the target subscription.

Quick usage
1. Make the script executable (if needed):
   `chmod +x assignment_2/deploy.sh`
2. Run the script:
   `./assignment_2/deploy.sh`
3. Enter the desired project name when prompted.

Behavior summary
- The script checks `az account show` to ensure you're logged in; if not, it exits with an error.
- If the project name is empty the script exits with an error.
- By default resource groups are created in `eastus`. Change the location directly in the script if required.

Exit codes & errors
- Exits with non-zero status if not logged in or if the project name is empty.
- If resource creation fails, inspect the Azure CLI output for details (permissions, subscription, quota, or naming conflicts).

Customization ideas(From AI)
- Add tags and policies when creating resource groups (`--tags` and `--subscription` flags).
- Accept command-line arguments for project name and location to enable automation(I thought of this one).
- Wrap creation in error handling/rollback for partial failures.

Troubleshooting
- "Not logged in": run `az login` and re-run the script.
- Permission denied: ensure the current account has Contributor or Owner role on the subscription/resource group scope.
- Region errors: pick a different `--location` supported by your subscription.


## Assignment 3

This assignment includes two Bash deployment scripts that create management and department resource groups and basic resources in Azure.

Files
- `assignment_3/deploy_scene_1.sh` — creates a management resource group, a storage account, and a virtual network. Note: the script currently hardcodes values such as storage account name, and resource names.
- `assignment_3/deploy_scene_2.sh` — ensures a set of default department resource groups exist (Admissions, Finance, Library, E-Learning) and can interactively add more. It sanitizes department names into resource-group-friendly identifiers and tags groups with the Department name.

Prerequisites
- Azure CLI installed and on PATH (`az`).
- You must be logged in: `az login`.
- Sufficient permissions to create resource groups, storage accounts and network resources in the target subscription.

Quick usage
1. Make the scripts executable (if needed):
   `chmod +x assignment_3/deploy_scene_1.sh assignment_3/deploy_scene_2.sh`
2. Run the management script:
   `./assignment_3/deploy_scene_1.sh`
3. Run the department script:
   `./assignment_3/deploy_scene_2.sh`

Behavior summary
- Both scripts abort on first error (`set -e`).
- `deploy_scene_1.sh`:
  - Checks Azure login.
  - Creates a management resource group (`Management-RG`) in `eastus`.
  - Creates a storage account (`techcrushmanagementstg`) — storage account names must be globally unique and lowercase.
  - Creates a virtual network (`Management-VNet`).
- `deploy_scene_2.sh`:
  - Checks Azure login.
  - Defines default department names and ensures an `-RG` resource group exists for each.
  - Uses a sanitize function to produce safe RG names (lowercase, hyphen-separated).
  - Skips creation if an RG already exists and supports interactive addition of more departments.

Customization ideas
- Parameterize project, subscription, location, and resource names via command-line flags or environment variables.
- Add `--tags` and policy assignments for governance.
- Add idempotent checks and improved logging; consider `az group exists` style checks for efficiency.

Troubleshooting
- "Not logged in": run `az login` and re-run the script.
- Storage account creation fails: ensure the storage account name is unique and valid (lowercase, 3-24 chars, numbers and letters only).
- Permission denied: ensure the current account has Contributor or Owner role on the subscription/resource group scope.
- Region errors: change the `--location` value to a supported region.