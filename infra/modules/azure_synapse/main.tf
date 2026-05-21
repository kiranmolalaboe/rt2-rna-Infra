resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_storage_account" "this" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.this.name
  location                 = azurerm_resource_group.this.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_synapse_workspace" "this" {
  name                                 = var.synapse_workspace_name
  resource_group_name                  = azurerm_resource_group.this.name
  location                             = azurerm_resource_group.this.location
  storage_data_lake_gen2_filesystem_id = azurerm_storage_account.this.id
  sql_administrator_login              = var.sql_admin_user
  sql_administrator_login_password     = var.sql_admin_password

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_synapse_sql_pool" "this" {
  name                = var.sql_pool_name
  synapse_workspace_id = azurerm_synapse_workspace.this.id
  sku_name            = var.sql_pool_sku
  create_mode         = "Default"
}

resource "azurerm_synapse_integration_runtime_self_hosted" "this" {
  name                = var.integration_runtime_name
  synapse_workspace_id = azurerm_synapse_workspace.this.id
  description         = "Self-hosted IR for on-prem connectivity"
}
