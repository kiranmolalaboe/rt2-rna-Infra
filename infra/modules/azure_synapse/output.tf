output "synapse_workspace_id" {
  value = azurerm_synapse_workspace.this.id
}

output "sql_pool_id" {
  value = azurerm_synapse_sql_pool.this.id
}

output "integration_runtime_auth_key" {
  value     = azurerm_synapse_integration_runtime_self_hosted.this.primary_authorization_key
  sensitive = true
}
