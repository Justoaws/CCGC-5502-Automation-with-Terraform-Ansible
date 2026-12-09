variable "resource_group_name" {
  description = "Resource group for shared resources"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Required project tags"
  type        = map(string)
}

variable "storage_account_name" {
  description = "Globally unique storage account name"
  type        = string
}


variable "workspace_name" {
  description = "Log Analytics workspace name"
  type        = string
}


variable "workspace_sku" {
  description = "Log Analytics workspace SKU"
  type        = string
}


variable "workspace_retention_days" {
  description = "Log Analytics retention period"
  type        = number
}


variable "recovery_vault_name" {
  description = "Recovery Services vault name"
  type        = string
}


variable "recovery_vault_sku" {
  description = "Recovery Services vault SKU"
  type        = string
}


variable "storage_account_tier" {
  description = "Storage account tier"
  type        = string
}


variable "storage_replication_type" {
  description = "Storage account replication type"
  type        = string
}


variable "min_tls_version" {
  description = "Minimum storage account TLS version"
  type        = string
}
