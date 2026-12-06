resource "azurerm_managed_disk" "main" {
  name                 = "disk-swapshelf-data"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 32
  zone                 = var.vm_zone
}