output "storage_acc_name" {
  value       = [ for i in azurerm_storage_account.example : i.name ]
  description = "Storage account name"
}

output "rg-name"{
  value = azurerm_resource_group.az-rg[*].name
  description = "Resource group name"
}