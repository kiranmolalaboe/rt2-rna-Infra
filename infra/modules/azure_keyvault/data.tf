data "azurerm_client_config" "current"

data "azurerm_resource_group" "rg"{
name          = var.resource_group_name
}

data "azurerm_private_dns_zone" "pdns_st"{
   for_each                =    var.pe_type
   name                    =    each.value
   resource_group_name     =    var.dns_network_resource_group
   provider                =    azurerm.management
}

data "azurern_virtual_network" "vnet" {
name                      =  var.virtual_network_name
resource_group_name       = var.virtual_network_resource_group
}

data "azurerm_subnet" "snet_endpoint"{
   name                       = var.virtual_network_subnet
   resource_group_name        = var.virtual_network_resource_group
   virtual_network_name       = data.azurerm_virtual_network.vnet.name

}