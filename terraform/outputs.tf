output "resource_group_name" {
  description = "Nome do Resource Group do SwapShelf."
  value       = azurerm_resource_group.main.name
}

output "vm_name" {
  description = "Nome da máquina virtual."
  value       = module.compute.vm_name
}

output "vm_public_ip" {
  description = "IP público da máquina virtual."
  value       = module.compute.public_ip_address
}

output "public_subnet_id" {
  description = "ID da subnet pública."
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "ID da subnet privada."
  value       = module.network.private_subnet_id
}

output "data_disk_name" {
  description = "Nome do disco persistente."
  value       = module.storage.data_disk_name
}