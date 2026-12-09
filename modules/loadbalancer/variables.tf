variable "resource_group_name" {
  description = "Resource group containing the load balancer"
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

variable "linux_nic_ids" {
  description = "Network interface IDs of the Linux virtual machines"
  type        = map(string)
}


variable "public_ip_name" {
  description = "Configurable load balancer public ip name"
  type        = string
}


variable "dns_label" {
  description = "Configurable load balancer dns label"
  type        = string
}


variable "load_balancer_name" {
  description = "Configurable load balancer load balancer name"
  type        = string
}


variable "sku" {
  description = "Configurable load balancer sku"
  type        = string
}


variable "frontend_name" {
  description = "Configurable load balancer frontend name"
  type        = string
}


variable "backend_pool_name" {
  description = "Configurable load balancer backend pool name"
  type        = string
}


variable "probe_name" {
  description = "Configurable load balancer probe name"
  type        = string
}


variable "probe_protocol" {
  description = "Configurable load balancer probe protocol"
  type        = string
}


variable "probe_port" {
  description = "Configurable load balancer probe port"
  type        = number
}


variable "probe_path" {
  description = "Configurable load balancer probe path"
  type        = string
}


variable "rule_name" {
  description = "Configurable load balancer rule name"
  type        = string
}


variable "rule_protocol" {
  description = "Configurable load balancer rule protocol"
  type        = string
}


variable "frontend_port" {
  description = "Configurable load balancer frontend port"
  type        = number
}


variable "backend_port" {
  description = "Configurable load balancer backend port"
  type        = number
}
