resource "azurerm_storage_account" "sa"{

name                            = var.storage_account_name
resource_group_name             =  data.azurerm_resource_group.rg.name
location                        = data.azurerm_resource_group.rg.location
account_tier                    = var.account_tier
account_replication_type        = var.account_replication_type
account_kind                    = var.account_kind

is_hns_enabled                  = true

min_tls_version                  = "TLS1_2"
allow_nested_items_to_be_public  = false
shared_access_key_enabled        = true
public_network_access_enabled    = var.public_network_access_enabled

blob_properties {
       versioning_enabled   = true
       change_feed_enabled  = true

       delete_retention_policy {
       
       days = var.blob_soft_delete_days
       
       }

       container_delete_retention_policy {
       
       days = var.blob_soft_delete_days
       }
}


} 

#ADLF#

resource "azurerm_storage_data_lake_gen2_filesystem" "sadl" {
name                             = var.adls_filesystem_name2
storage_account_id               = azurerm_storage_account.sa.id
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