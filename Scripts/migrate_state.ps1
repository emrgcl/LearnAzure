# -----------------------------------------
# Variables - update to match your setup
# -----------------------------------------
$ResourceGroupName = "rg-man-prd-001"
$StorageAccountName = "stamansharedeuw002"   # must be lowercase, globally unique
$ContainerName = "tfstate"
$StateFileName = "platform.terraform.tfstate"

# -----------------------------------------
# Login to Azure (interactive browser login)
# -----------------------------------------
az login

# Optionally set subscription (if multiple subscriptions)
$SubId = (az account show --query id -o tsv)
az account set --subscription $SubId
<#
# -----------------------------------------
# Ensure container exists
# -----------------------------------------
az storage container create `
  --name $ContainerName `
  --account-name $StorageAccountName `
  --auth-mode login
#>
# -----------------------------------------
# Initialize Terraform with AzureRM backend
# -----------------------------------------
terraform init `
  -reconfigure `
  -migrate-state `
  -backend-config="resource_group_name=$ResourceGroupName" `
  -backend-config="storage_account_name=$StorageAccountName" `
  -backend-config="container_name=$ContainerName" `
  -backend-config="key=$StateFileName" `
  -backend-config="subscription_id=$SubId" `
  -backend-config="use_azuread_auth=true"
