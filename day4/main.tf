resource "azurerm_storage_account" "example" {
  # it is possible to use count or for_each to create multiple instances of a resource based on the length of a list variable. In this example, we are using count to create multiple storage accounts based on the length of the storage_acc_name variable. The name of each storage account is determined by the value at the corresponding index in the storage_acc_name list. The resource group name and location are derived from the azurerm_resource_group.az-rg resource. The account tier and replication type are set to the first values in their respective lists. Tags are applied to each storage account using values from the tag-value map variable.
  # count                    = length(var.storage_acc_name)
  # using count for creating the storage accounts based on the length of the storage_acc_name variable

  # name                     = var.storage_acc_name[count.index]

  name                     = each.value
  for_each                 = var.storage_acc_name
  
  resource_group_name      = azurerm_resource_group.az-rg.name
  location                 = azurerm_resource_group.az-rg.location
  account_tier             = var.account_tier[0]
  account_replication_type = var.replication_type[0]


  tags = {
    environment = var.tag-value["environment"]
    managed_by  = var.tag-value["managed_by"]
    deployment  = var.tag-value["deployment"]
  }
}