output "private_ip" {
  value       = azurerm_network_interface.main.private_ip_address
  description = "The private IP address of the VM"
}