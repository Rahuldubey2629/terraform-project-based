output "storage_acc_name" {
  value = azurerm_storage_account.example[*].name
  description = "Storage account name"
}