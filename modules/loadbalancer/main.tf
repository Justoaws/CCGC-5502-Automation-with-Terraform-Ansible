resource "azurerm_public_ip" "loadbalancer" {
  name                = var.public_ip_name
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = var.sku
  domain_name_label   = var.dns_label

  tags = var.tags
}

resource "azurerm_lb" "this" {
  name                = var.load_balancer_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku

  frontend_ip_configuration {
    name                 = var.frontend_name
    public_ip_address_id = azurerm_public_ip.loadbalancer.id
  }

  tags = var.tags
}

resource "azurerm_lb_backend_address_pool" "linux" {
  name            = var.backend_pool_name
  loadbalancer_id = azurerm_lb.this.id
}

resource "azurerm_lb_probe" "http" {
  name            = var.probe_name
  loadbalancer_id = azurerm_lb.this.id
  protocol        = var.probe_protocol
  port            = var.probe_port
  request_path    = var.probe_path
}

resource "azurerm_lb_rule" "http" {
  name                           = var.rule_name
  loadbalancer_id                = azurerm_lb.this.id
  protocol                       = var.rule_protocol
  frontend_port                  = var.frontend_port
  backend_port                   = var.backend_port
  frontend_ip_configuration_name = var.frontend_name
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.linux.id]
  probe_id                       = azurerm_lb_probe.http.id
}

resource "azurerm_network_interface_backend_address_pool_association" "linux" {
  for_each = var.linux_nic_ids

  network_interface_id    = each.value
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.linux.id
}
