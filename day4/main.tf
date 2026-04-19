resource "azurerm_storage_account" "example" {
  name                     = "storagetnametesting1001${count.index}"
  resource_group_name      = azurerm_resource_group.az-rg.name
  location                 = azurerm_resource_group.az-rg.location
  account_tier             = var.account_tier[0]
  account_replication_type = var.replication_type[0]
  count                    = var.count_value

  tags = {
    environment = var.tag-value["environment"]
    managed_by  = var.tag-value["managed_by"]
    deployment  = var.tag-value["deployment"]
  }
}