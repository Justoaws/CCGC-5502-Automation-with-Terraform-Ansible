variable "resource_group_name" {
  description = "Resource group containing the Windows virtual machine"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the Windows virtual machine"
  type        = string
}

variable "storage_account_uri" {
  description = "Storage account used for boot diagnostics"
  type        = string
}

variable "tags" {
  description = "Mandatory project tags"
  type        = map(string)
}

variable "admin_username" {
  description = "Windows administrator username"
  type        = string
  default     = "azureadmin"
}

variable "admin_password" {
  description = "Windows administrator password"
  type        = string
  sensitive   = true
}

variable "vm_size" {
  description = "Windows virtual machine size"
  type        = string
  default     = "Standard_D2as_v7"
}


variable "vm_name" {
  description = "Windows virtual machine name"
  type        = string
  default     = "9410-windows-vm"
}


variable "computer_name" {
  description = "Windows computer hostname"
  type        = string
  default     = "9410-WINVM"
}


variable "os_disk_size_gb" {
  description = "Windows operating system disk size in GB"
  type        = number
  default     = 127
}

variable "os_disk_caching" {
  description = "Windows OS disk caching mode"
  type        = string
  default     = "ReadWrite"
}

variable "os_disk_storage_account_type" {
  description = "Windows OS disk storage account type"
  type        = string
  default     = "Standard_LRS"
}
