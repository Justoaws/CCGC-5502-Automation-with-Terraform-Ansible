variable "resource_group_name" {
  description = "Resource group containing PostgreSQL"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Project tags"
  type        = map(string)
}

variable "administrator_login" {
  description = "PostgreSQL administrator username"
  type        = string
  default     = "pgadmin9410"
}

variable "administrator_password" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}


variable "server_name" {
  description = "PostgreSQL flexible server name"
  type        = string
  default     = "9410-pg-n10039410"
}


variable "postgres_version" {
  description = "PostgreSQL engine version"
  type        = string
  default     = "16"
}


variable "zone" {
  description = "PostgreSQL availability zone"
  type        = string
  default     = "3"
}


variable "storage_mb" {
  description = "PostgreSQL storage capacity in MB"
  type        = number
  default     = 32768
}


variable "storage_tier" {
  description = "PostgreSQL storage performance tier"
  type        = string
  default     = "P4"
}


variable "sku_name" {
  description = "PostgreSQL compute SKU"
  type        = string
  default     = "B_Standard_B1ms"
}


variable "backup_retention_days" {
  description = "PostgreSQL backup retention period in days"
  type        = number
  default     = 7
}
