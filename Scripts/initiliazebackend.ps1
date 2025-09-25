# make sure you're logged in to the correct tenant/sub
#$TenantId = "590bad91-364d-4876-b079-51327a97452c"
$SubId    = "8173c4ad-001e-46f9-b5a2-4b37b323a079"
az account set --subscription $SubId

# init pointing to the existing blob state
terraform init `
  -reconfigure `
  -backend-config="resource_group_name=rg-man-prd-001" `
  -backend-config="storage_account_name=stamansharedeuw002" `
  -backend-config="container_name=tfstate" `
  -backend-config="key=platform.terraform.tfstate" `
  -backend-config="subscription_id=$SubId" `
  -backend-config="use_azuread_auth=true"
