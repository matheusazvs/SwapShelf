output "vm_id" {
  description = "ID da máquina virtual SwapShelf."
  value       = azurerm_linux_virtual_machine.main.id
}

output "vm_name" {
  description = "Nome da máquina virtual."
  value       = azurerm_linux_virtual_machine.main.name
}

output "public_ip_address" {
  description = "Endereço IP público da máquina virtual."
  value       = azurerm_public_ip.main.ip_address
}