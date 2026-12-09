variable "resource_group_name" {
  description = "Resource group containing the data disks"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Mandatory project tags"
  type        = map(string)
}

variable "linux_vm_ids" {
  description = "IDs of the three Linux virtual machines"
  type        = map(string)
}

variable "windows_vm_id" {
  description = "ID of the Windows virtual machine"
  type        = string
}

variable "disk_size_gb" {
  description = "Size of each managed data disk in GB"
  type        = number
  default     = 10
}


variable "linux_vm_zones" {
  description = "Availability zones assigned to Linux virtual machines"
  type        = map(string)
}


variable "storage_account_type" {
  description = "Managed disk storage account type"
  type        = string
}


variable "create_option" {
  description = "Managed disk creation option"
  type        = string
}


variable "lun" {
  description = "Data disk logical unit number"
  type        = number
}


variable "caching" {
  description = "Data disk caching mode"
  type        = string
}


variable "name_prefix" {
  description = "Managed data disk name prefix"
  type        = string
}
