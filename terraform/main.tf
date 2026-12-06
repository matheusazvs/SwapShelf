resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
}

module "network" {
  source = "./modules/network"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  allowed_ssh_cidr    = var.allowed_ssh_cidr
}

module "storage" {
  source = "./modules/storage"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  vm_zone             = var.vm_zone
}

module "compute" {
  source = "./modules/compute"

  resource_group_name  = azurerm_resource_group.main.name
  location             = azurerm_resource_group.main.location
  vm_size              = var.vm_size
  vm_zone              = var.vm_zone
  admin_username       = var.admin_username
  ssh_public_key_path  = var.ssh_public_key_path
  compose_file_content = file("${path.root}/../compose.azure.yaml")

  subnet_id = module.network.public_subnet_id
  disk_id   = module.storage.data_disk_id
}