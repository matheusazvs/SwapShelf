output "public_subnet_id" {
  description = "ID da subnet pública utilizada pela máquina virtual."
  value       = azurerm_subnet.public.id
}

output "private_subnet_id" {
  description = "ID da subnet privada."
  value       = azurerm_subnet.private.id
}

output "network_security_group_id" {
  description = "ID do Network Security Group."
  value       = azurerm_network_security_group.main.id
}