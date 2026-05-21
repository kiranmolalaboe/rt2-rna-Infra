module "azure_rg" {
source                     =  "./modules/azure_rg"
name                       =   var.infrastructure.resource_group.name
location                   =   var.infrastructure.resource_group.location
tags                       =   var.infrastructure.tags
}