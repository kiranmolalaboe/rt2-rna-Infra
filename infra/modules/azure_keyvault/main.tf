resource "azurerm_key_vault" "keyvault" {
   name                       = var.name
   location                   = data.azurerm_resource_group.rg.location
   resource_group_name        = data.azurerm_resource_group.rg.name
   tenant_id                  = data.azurerm_client_config.current.tenant_id
   sku_name                   = var.sku
   soft_delete_retention_days = var.soft_delete_retention_days
   public_network_access_enabled = var.public_network_access_enabled

   enable_rbac_authorization = true

   access_policy = []

   tags  = var.tags

   lifecycle {
     ignore_change = [tags]
   }
  
}

resource "azurerm_private_endpoint" "pep"
{

for_each = var.pe_type

name                        = "${var.name}-${each.key}"
location                    = data.azurerm_resource_group.rg.location
resource_group_name         = data.azurerm_resource_group.rg.name
subnet_id                   = data.azurerm_subnet.snet_endpoint.id

private_service_connection {
name                              = lower("${var.name}-${each.key}-sc")
private_connection_resource_id    = azurerm_key_vault.keyvault.id
subresource_names                 = ["${each.key}"]
is_manual_connection              = false
}

ip_configuration {
 name                          = lower("${var.name}-${each.key}-ip-config")
 private_ip_address            = var.pe_ip[each.key]
 subresource_names             = "${each.key}"
 member_name                   = "default"
 }

private_dns_zone_group {
name                            = each.value
private_dns_zone_ids            = [data.azurerm_private_dns_zone.pdns_st[each.key].id]
}

tags = var.tags
   lifecycle {
     ignore_change = [tags]
   }

}