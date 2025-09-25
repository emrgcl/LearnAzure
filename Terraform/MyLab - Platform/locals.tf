locals {
  hub_subnet_addresses = flatten([
    azurerm_subnet.snet-id-dc-euw-001.address_prefixes,
    azurerm_subnet.snet-id-kv-euw-001.address_prefixes,
    azurerm_subnet.snet-man-shared-euw-001.address_prefixes,
    azurerm_subnet.snet-wrk-shared-euw-001.address_prefixes
  ])
  dc_allow_subnet_addresses = flatten([
    local.hub_subnet_addresses,azurerm_subnet.snet-con-bas-euw-001.address_prefixes,
    azurerm_subnet.snet-con-vpng-euw-001.address_prefixes])
    my_ip_cidr = "${trimspace(data.http.myip.response_body)}/32"
    my_ip = trimspace(data.http.myip.response_body)
}