module "rgroup" {
  source = "./modules/rgroup"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

module "network" {
  source = "./modules/network"

  resource_group_name         = module.rgroup.resource_group_name
  location                    = var.location
  tags                        = var.tags
  virtual_network_name        = var.virtual_network_name
  address_space               = var.address_space
  subnet_prefixes             = var.subnet_prefixes
  subnet_name                 = var.subnet_name
  nsg_name                    = var.nsg_name
  admin_source_address_prefix = var.admin_source_address_prefix
  security_rules              = var.network_security_rules
}

module "common" {
  source = "./modules/common"

  resource_group_name      = module.rgroup.resource_group_name
  location                 = var.location
  tags                     = var.tags
  storage_account_name     = var.storage_account_name
  workspace_name           = var.log_analytics_workspace_name
  workspace_sku            = var.log_analytics_sku
  workspace_retention_days = var.log_analytics_retention_days
  recovery_vault_name      = var.recovery_vault_name
  recovery_vault_sku       = var.recovery_vault_sku
  storage_account_tier     = var.storage_account_tier
  storage_replication_type = var.storage_replication_type
  min_tls_version          = var.storage_min_tls_version
}

module "vmlinux" {
  source = "./modules/vmlinux"

  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  subnet_id           = module.network.subnet_id
  storage_account_uri = module.common.storage_account_primary_blob_endpoint
  tags                = var.tags

  admin_username               = var.linux_admin_username
  ssh_public_key_path          = var.linux_ssh_public_key_path
  vm_size                      = var.linux_vm_size
  os_disk_size_gb              = var.linux_os_disk_size_gb
  os_disk_caching              = var.linux_os_disk_caching
  os_disk_storage_account_type = var.linux_os_disk_storage_account_type
  vm_names                     = var.linux_vm_names
  vm_zones                     = var.linux_vm_zones
}

module "vmwindows" {
  source = "./modules/vmwindows"

  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  subnet_id           = module.network.subnet_id
  storage_account_uri = module.common.storage_account_primary_blob_endpoint
  tags                = var.tags

  admin_username               = var.windows_admin_username
  admin_password               = var.windows_admin_password
  vm_size                      = var.windows_vm_size
  vm_name                      = var.windows_vm_name
  computer_name                = var.windows_computer_name
  os_disk_size_gb              = var.windows_os_disk_size_gb
  os_disk_caching              = var.windows_os_disk_caching
  os_disk_storage_account_type = var.windows_os_disk_storage_account_type
}

module "datadisk" {
  source = "./modules/datadisk"

  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  tags                = var.tags

  linux_vm_ids   = module.vmlinux.linux_vm_ids
  linux_vm_zones = module.vmlinux.linux_vm_zones
  windows_vm_id  = module.vmwindows.windows_vm_id

  disk_size_gb         = var.data_disk_size_gb
  storage_account_type = var.data_disk_storage_type
  create_option        = var.data_disk_create_option
  lun                  = var.data_disk_lun
  caching              = var.data_disk_caching
  name_prefix          = var.data_disk_name_prefix
}

module "loadbalancer" {
  source = "./modules/loadbalancer"

  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  tags                = var.tags
  linux_nic_ids       = module.vmlinux.linux_nic_ids
  public_ip_name      = var.load_balancer_public_ip_name
  dns_label           = var.load_balancer_dns_label
  load_balancer_name  = var.load_balancer_name
  sku                 = var.load_balancer_sku
  frontend_name       = var.load_balancer_frontend_name
  backend_pool_name   = var.load_balancer_backend_pool_name
  probe_name          = var.load_balancer_probe_name
  probe_protocol      = var.load_balancer_probe_protocol
  probe_port          = var.load_balancer_probe_port
  probe_path          = var.load_balancer_probe_path
  rule_name           = var.load_balancer_rule_name
  rule_protocol       = var.load_balancer_rule_protocol
  frontend_port       = var.load_balancer_frontend_port
  backend_port        = var.load_balancer_backend_port
}

module "database" {
  source = "./modules/database"

  resource_group_name    = module.rgroup.resource_group_name
  location               = var.location
  tags                   = var.tags
  administrator_login    = var.postgres_admin_login
  server_name            = var.postgres_server_name
  postgres_version       = var.postgres_version
  zone                   = var.postgres_zone
  storage_mb             = var.postgres_storage_mb
  storage_tier           = var.postgres_storage_tier
  sku_name               = var.postgres_sku_name
  backup_retention_days  = var.postgres_backup_retention_days
  administrator_password = var.postgres_admin_password
}
