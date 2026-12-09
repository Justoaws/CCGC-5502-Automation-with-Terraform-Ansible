resource "azurerm_postgresql_flexible_server" "this" {
  name                = var.server_name
  resource_group_name = var.resource_group_name
  location            = var.location
  zone                = var.zone

  version                = var.postgres_version
  administrator_login    = var.administrator_login
  administrator_password = var.administrator_password

  storage_mb   = var.storage_mb
  storage_tier = var.storage_tier

  sku_name                      = var.sku_name
  backup_retention_days         = var.backup_retention_days
  geo_redundant_backup_enabled  = false
  public_network_access_enabled = true

  tags = var.tags
}
