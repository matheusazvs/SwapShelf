output "data_disk_id" {
  description = "ID do disco gerido para persistência dos dados."
  value       = azurerm_managed_disk.main.id
}

output "data_disk_name" {
  description = "Nome do disco gerido."
  value       = azurerm_managed_disk.main.name
}