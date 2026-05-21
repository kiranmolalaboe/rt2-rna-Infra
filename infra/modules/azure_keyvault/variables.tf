variable  "name" {
type     = string
description   = "Azure Keyvault name"
}


variable  "resource_group_name" {
type     = string
description   = "Azure Resource group name"
}

variable  "dns_network_resource_group" {

description   = "Azure Resource Group holding VNets/Subnets/ Private Endpoints name"
}

variable  "virtual_network_resource_group" {
type     = string
description   = "Azure Vnet Resource group"
}


variable  "virtual_network_name" {
type     = string
description   = "Azure virtual network name"
}


variable  "virtual_network_subnet" {
type     = string
description   = "Azure Virtual Network Subnets"
}

variable  "tags" {
type     = map(string)
description   = "Azure tags list"
}


variable  "public_network_access_enabled" {
type     = string
default  = false
}


variable  "public_network_access" {
type     = string
default  = "Disabled"
}

variable  "pe_ip" {
type     = map(string)

}

variable  "pe_type" {
type     = map(string)
default  = {
"azconfig" : "privatelink.vaultcore.azure.net"
}
}

variable  "sku" {
type     = string
default  = "standard"
}

variable  "soft_delete_retention_days" {
type     = string
default  = 90
}