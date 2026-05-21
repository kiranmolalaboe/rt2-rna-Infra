variable "resource_group_name" {
  type = string
}

variable "location" {
  type    = string
  default = "westeurope"
}

variable "storage_account_name" {
  type = string
}

variable "synapse_workspace_name" {
  type = string
}

variable "sql_admin_user" {
  type = string
}

variable "sql_admin_password" {
  type      = string
  sensitive = true
}

variable "sql_pool_name" {
  type = string
}

variable "sql_pool_sku" {
  type    = string
  default = "DW100c"
}

variable "integration_runtime_name" {
  type = string
}
