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
