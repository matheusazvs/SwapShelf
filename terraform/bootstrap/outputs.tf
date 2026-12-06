output "resource_group_name" {
  description = "Resource Group que aloja o estado remoto."
  value       = azurerm_resource_group.tfstate.name
}

output "storage_account_name" {
  description = "Nome da Storage Account do backend."
  value       = azurerm_storage_account.tfstate.name
}

output "container_name" {
  description = "Nome do Blob Container do backend."
  value       = azurerm_storage_container.tfstate.name
}