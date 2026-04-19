
resource "azurerm_resource_group" "az-rg" {
  name     = "${var.az-rg-name}-resources"
  location = var.allowed_locations[0]
}