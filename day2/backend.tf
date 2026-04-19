terraform {
  backend "azurerm" {
    # use_cli              = true
    # use_azuread_auth     = true
    resource_group_name  = "tfstate-day02"
    storage_account_name = "day0219762"
    container_name       = "tfstate"
    key                  = "prod.terraform.tfstate"
  }
}
