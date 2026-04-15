terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.68.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {
    
  }
}


resource "azurerm_resource_group" "exp" {
  name     = "rg-01"
  location = "West Europe"
}

resource "azurerm_storage_account" "first-storage-account-1993" {
  name                     = "firstoragecount993"
  resource_group_name      = azurerm_resource_group.exp.name
  location                 = azurerm_resource_group.exp.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = { name = "deV" }

}
