resource "azurerm_storage_account" "stamansharedeuw002" {
  provider                 = azurerm.management
  name                     = "stamansharedeuw002"
  resource_group_name      = azurerm_resource_group.rg-man-prd-001.name
  location                 = azurerm_resource_group.rg-man-prd-001.location
  account_tier             = var.account_tier
  account_kind             = var.account_kind
  account_replication_type = var.account_replication_type

  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false
  #public_network_access_enabled   = true  # back to Enabled

  network_rules {
    default_action = "Deny"
    ip_rules       = [local.my_ip]   # your IP/32
    bypass         = ["AzureServices"]
  }

  tags = {
    environment = "management"
  }
  
}

resource "azapi_update_resource" "sa_pna" {
  type        = "Microsoft.Storage/storageAccounts@2023-01-01"
  resource_id = azurerm_storage_account.stamansharedeuw002.id
  body = jsonencode({
    properties = {
      publicNetworkAccess = "Enabled"
    }
  })
}
