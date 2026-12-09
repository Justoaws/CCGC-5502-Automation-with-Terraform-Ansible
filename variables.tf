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


variable "virtual_network_name" {
  description = "Name of the main virtual network"
  type        = string
  default     = "9410-HumberID-VNET"
}

variable "subnet_name" {
  description = "Name of the main subnet"
  type        = string
  default     = "9410-HumberID-SUBNET"
}

variable "nsg_name" {
  description = "Name of the main network security group"
  type        = string
  default     = "9410-HumberID-NSG"
}

variable "address_space" {
  description = "Main virtual network address space"
  type        = list(string)
  default     = ["10.10.0.0/16"]
}

variable "subnet_prefixes" {
  description = "Main subnet address prefixes"
  type        = list(string)
  default     = ["10.10.1.0/24"]
}

variable "storage_account_name" {
  description = "Name of the shared Azure Storage Account"
  type        = string
  default     = "9410common"
}

variable "linux_admin_username" {
  description = "Linux virtual machine administrator username"
  type        = string
  default     = "azureuser"
}

variable "linux_ssh_public_key_path" {
  description = "Path to the Linux administrator public SSH key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "linux_vm_size" {
  description = "Azure Linux virtual machine size"
  type        = string
  default     = "Standard_D2plds_v6"
}

variable "linux_vm_names" {
  description = "Names of the Linux virtual machines"
  type        = set(string)
  default = [
    "9410-linux-vm1",
    "9410-linux-vm2",
    "9410-linux-vm3"
  ]
}

variable "linux_vm_zones" {
  description = "Availability zones assigned to Linux virtual machines"
  type        = map(string)
  default = {
    "9410-linux-vm1" = "1"
    "9410-linux-vm2" = "2"
    "9410-linux-vm3" = "3"
  }
}

variable "windows_admin_username" {
  description = "Windows virtual machine administrator username"
  type        = string
  default     = "azureadmin"
}

variable "windows_vm_size" {
  description = "Azure Windows virtual machine size"
  type        = string
  default     = "Standard_D2as_v7"
}

variable "data_disk_size_gb" {
  description = "Size in GB of each managed data disk"
  type        = number
  default     = 10
}

variable "postgres_admin_login" {
  description = "PostgreSQL administrator login"
  type        = string
  default     = "pgadmin9410"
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

# ==========================================
# NETWORK CONFIGURATION
# ==========================================





# ==========================================
# LINUX VM CONFIGURATION
# ==========================================






variable "linux_os_disk_size_gb" {
  description = "Linux operating system disk size in GB"
  type        = number
  default     = 32
}

# ==========================================
# WINDOWS VM CONFIGURATION
# ==========================================



variable "windows_vm_name" {
  description = "Windows virtual machine name"
  type        = string
  default     = "9410-windows-vm"
}

variable "windows_computer_name" {
  description = "Windows computer hostname"
  type        = string
  default     = "9410-WINVM"
}

variable "windows_os_disk_size_gb" {
  description = "Windows operating system disk size in GB"
  type        = number
  default     = 127
}

# ==========================================
# DATA DISK CONFIGURATION
# ==========================================


# ==========================================
# POSTGRESQL CONFIGURATION
# ==========================================


variable "postgres_server_name" {
  description = "PostgreSQL server name"
  type        = string
  default     = "9410-pg-n10039410"
}

variable "postgres_version" {
  description = "PostgreSQL server version"
  type        = string
  default     = "16"
}

variable "postgres_zone" {
  description = "PostgreSQL availability zone"
  type        = string
  default     = "3"
}

variable "postgres_storage_mb" {
  description = "PostgreSQL storage capacity in MB"
  type        = number
  default     = 32768
}

variable "postgres_storage_tier" {
  description = "PostgreSQL storage performance tier"
  type        = string
  default     = "P4"
}

variable "postgres_sku_name" {
  description = "PostgreSQL compute SKU"
  type        = string
  default     = "B_Standard_B1ms"
}

variable "postgres_backup_retention_days" {
  description = "PostgreSQL backup retention period"
  type        = number
  default     = 7
}


variable "log_analytics_workspace_name" {
  description = "Log Analytics workspace name"
  type        = string
  default     = "9410-humber-law"
}


variable "log_analytics_sku" {
  description = "Log Analytics workspace pricing tier"
  type        = string
  default     = "PerGB2018"
}


variable "log_analytics_retention_days" {
  description = "Log Analytics data retention in days"
  type        = number
  default     = 30
}


variable "recovery_vault_name" {
  description = "Recovery Services vault name"
  type        = string
  default     = "humber-9410-rsv"
}


variable "recovery_vault_sku" {
  description = "Recovery Services vault SKU"
  type        = string
  default     = "Standard"
}


variable "storage_account_tier" {
  description = "Shared storage account performance tier"
  type        = string
  default     = "Standard"
}


variable "storage_replication_type" {
  description = "Shared storage account replication type"
  type        = string
  default     = "LRS"
}


variable "storage_min_tls_version" {
  description = "Minimum TLS version for the storage account"
  type        = string
  default     = "TLS1_2"
}


variable "network_security_rules" {
  description = "Configurable inbound network security rules"
  type = map(object({
    name                   = string
    priority               = number
    destination_port_range = string
    source_address_prefix  = string
  }))
  default = {
    ssh = {
      name                   = "Allow-SSH"
      priority               = 100
      destination_port_range = "22"
      source_address_prefix  = "142.180.160.135/32"
    }
    rdp = {
      name                   = "Allow-RDP"
      priority               = 110
      destination_port_range = "3389"
      source_address_prefix  = "142.180.160.135/32"
    }
    winrm = {
      name                   = "Allow-WinRM"
      priority               = 120
      destination_port_range = "5985"
      source_address_prefix  = "142.180.160.135/32"
    }
    http = {
      name                   = "Allow-HTTP"
      priority               = 130
      destination_port_range = "80"
      source_address_prefix  = "*"
    }
  }
}


variable "data_disk_storage_type" {
  description = "Managed data disk storage account type"
  type        = string
  default     = "Standard_LRS"
}


variable "data_disk_create_option" {
  description = "Managed data disk creation option"
  type        = string
  default     = "Empty"
}


variable "data_disk_lun" {
  description = "Logical unit number for attached data disks"
  type        = number
  default     = 0
}


variable "data_disk_caching" {
  description = "Caching mode for attached data disks"
  type        = string
  default     = "ReadWrite"
}


variable "data_disk_name_prefix" {
  description = "Prefix used for managed data disk names"
  type        = string
  default     = "9410-"
}


variable "load_balancer_public_ip_name" {
  description = "Load balancer public IP resource name"
  type        = string
  default     = "9410-lb-public-ip"
}


variable "load_balancer_dns_label" {
  description = "Load balancer public DNS label"
  type        = string
  default     = "lb9410-linux"
}


variable "load_balancer_name" {
  description = "Azure load balancer name"
  type        = string
  default     = "9410-linux-loadbalancer"
}


variable "load_balancer_sku" {
  description = "Azure load balancer SKU"
  type        = string
  default     = "Standard"
}


variable "load_balancer_frontend_name" {
  description = "Load balancer frontend configuration name"
  type        = string
  default     = "9410-lb-frontend"
}


variable "load_balancer_backend_pool_name" {
  description = "Load balancer backend pool name"
  type        = string
  default     = "9410-linux-backend-pool"
}


variable "load_balancer_probe_name" {
  description = "Load balancer health probe name"
  type        = string
  default     = "9410-http-health-probe"
}


variable "load_balancer_probe_protocol" {
  description = "Load balancer health probe protocol"
  type        = string
  default     = "Http"
}


variable "load_balancer_probe_port" {
  description = "Load balancer health probe port"
  type        = number
  default     = 80
}


variable "load_balancer_probe_path" {
  description = "HTTP health probe request path"
  type        = string
  default     = "/"
}


variable "load_balancer_rule_name" {
  description = "Load balancing rule name"
  type        = string
  default     = "9410-http-loadbalancing-rule"
}


variable "load_balancer_rule_protocol" {
  description = "Load balancing rule protocol"
  type        = string
  default     = "Tcp"
}


variable "load_balancer_frontend_port" {
  description = "Load balancer frontend port"
  type        = number
  default     = 80
}


variable "load_balancer_backend_port" {
  description = "Load balancer backend port"
  type        = number
  default     = 80
}

variable "linux_os_disk_caching" {
  description = "Linux OS disk caching mode"
  type        = string
  default     = "ReadWrite"
}

variable "linux_os_disk_storage_account_type" {
  description = "Linux OS disk storage account type"
  type        = string
  default     = "Standard_LRS"
}

variable "windows_os_disk_caching" {
  description = "Windows OS disk caching mode"
  type        = string
  default     = "ReadWrite"
}

variable "windows_os_disk_storage_account_type" {
  description = "Windows OS disk storage account type"
  type        = string
  default     = "Standard_LRS"
}
