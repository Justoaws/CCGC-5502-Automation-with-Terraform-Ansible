variable "location" {
  description = "Azure region for all project resources"
  type        = string
  default     = "canadacentral"
}

variable "resource_group_name" {
  description = "Main project resource group name"
  type        = string
  default     = "9410-HumberID-RG"
}

variable "tags" {
  description = "Mandatory tags for the CCGC 5502 project"
  type        = map(string)

  default = {
    Project        = "CCGC 5502 Automation Project"
    Name           = "Justin.Mebodo"
    ExpirationDate = "2028-12-31"
    Environment    = "Lab"
  }
}

variable "windows_admin_password" {
  description = "Administrator password for the Windows virtual machine"
  type        = string
  sensitive   = true
}

variable "postgres_admin_password" {
  description = "Administrator password for PostgreSQL"
  type        = string
  sensitive   = true
}

variable "admin_source_address_prefix" {
  description = "Public IPv4 address allowed to access SSH, RDP and WinRM"
  type        = string
  default     = "142.180.160.135/32"
}
