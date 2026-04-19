
resource "azurerm_resource_group" "az-rg" {
  name     = "${var.prefix}-resources"
  location = "West Europe"
}