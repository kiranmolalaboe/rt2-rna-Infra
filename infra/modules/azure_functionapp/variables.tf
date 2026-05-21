variable "resource_group_name" {
  type        = string
  description = "Name of the resource group."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "storage_account_name" {
  type        = string
  description = "Storage account name (must be globally unique)."
}

variable "app_service_plan_name" {
  type        = string
  description = "App Service Plan name."
}

variable "app_service_plan_sku" {
  type        = string
  description = "SKU for the App Service Plan (e.g. Y1, B1, P1v3)."
  default     = "Y1"
}

variable "function_app_name" {
  type        = string
  description = "Function App name."
}

variable "functions_extension_version" {
  type        = string
  description = "Functions runtime version (e.g. ~4)."
  default     = "~4"
}

variable "worker_runtime" {
  type        = string
  description = "Functions worker runtime (dotnet, node, python, java, powershell, custom)."
  default     = "node"
}

variable "node_version" {
  type        = string
  description = "Node version for Linux stack (e.g. 18)."
  default     = "18"
}

variable "python_version" {
  type        = string
  description = "Python version for Linux stack (e.g. 3.11). Leave empty if not using Python."
  default     = ""
}

variable "use_custom_runtime" {
  type        = bool
  description = "Whether to use a custom container/runtime."
  default     = false
}

variable "app_settings" {
  type        = map(string)
  description = "Additional app settings."
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "Resource tags."
  default     = {}
}
