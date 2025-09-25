resource "azurerm_firewall_policy" "afwp-con-euw-001" {
  name                = "afwp-con-euw-001"
  provider = azurerm.connectivity
  location            = azurerm_resource_group.rg-con-prd-001.location
  resource_group_name = azurerm_resource_group.rg-con-prd-001.name
}


resource "azurerm_firewall_policy_rule_collection_group" "afwprg-con-euw-001" {
  provider = azurerm.connectivity
  name               = "allow-icmp"
  firewall_policy_id = azurerm_firewall_policy.afwp-con-euw-001.id
  priority           = 100

  network_rule_collection {
    name     = "Allow-ICMP"
    priority = 100
    action   = "Allow"

    rule {
      name                  = "AllowICMP"
      protocols             = ["ICMP"]
      source_addresses      = local.hub_subnet_addresses
      destination_addresses = local.hub_subnet_addresses
      destination_ports     = ["*"]
    }
  }
    network_rule_collection {
    name     = "Allow-AD"
    priority = 200
    action   = "Allow"

rule {
      name = "AD-Replication"
      protocols = ["Any"]
      source_addresses = local.dc_allow_subnet_addresses
      destination_addresses = azurerm_subnet.snet-id-dc-euw-001.address_prefixes # DC Subnet
      destination_ports = [
        "53",   # DNS
        "88",   # Kerberos
        "135",  # RPC
        "389",  # LDAP
        "445",  # SMB
        "464",  # Kerberos password change
        "636",  # LDAPS
        "3268", # Global Catalog LDAP
        "3269", # Global Catalog LDAPS
        "49152-65535" # Dynamic RPC
      ]
    }
  }
}

# Create an Azure Firewall
resource "azurerm_firewall" "afw-con-euw-001" {
    provider = azurerm.connectivity
    name                = "afw-con-euw-001"
    sku_name = "AZFW_VNet"
    sku_tier = "Standard"
    location            = azurerm_resource_group.rg-con-prd-001.location
    resource_group_name = azurerm_resource_group.rg-con-prd-001.name
    firewall_policy_id = azurerm_firewall_policy.afwp-con-euw-001.id

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.snet-con-afw-euw-001.id
    public_ip_address_id = azurerm_public_ip.pip-con-afw-prd-euw-001.id
  }
  depends_on = [ azurerm_subnet.snet-con-afw-euw-001,azurerm_public_ip.pip-con-afw-prd-euw-001 ]
}

# Create a public IP address for the Azure Firewall
resource "azurerm_public_ip" "pip-con-afw-prd-euw-001" {
  provider = azurerm.connectivity
  name                = "pip-con-afw-prd-euw-001"
  location            = azurerm_resource_group.rg-con-prd-001.location
  resource_group_name = azurerm_resource_group.rg-con-prd-001.name
  allocation_method   = "Static"
  sku                 = "Standard"
}