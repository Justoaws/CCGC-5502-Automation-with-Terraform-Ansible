terraform {
  backend "azurerm" {
    resource_group_name  = "tfstaten10039410RG"
    storage_account_name = "n10039410tfstate"
    container_name       = "tfstate"
    key                  = "ccgc5502.tfstate"
    use_azuread_auth     = true
    use_cli              = true
  }
}
