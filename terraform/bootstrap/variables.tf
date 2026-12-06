variable "location" {
  description = "Região Azure onde será criada a Storage Account."
  type        = string
  default     = "westeurope"
}

variable "resource_group_name" {
  description = "Resource Group dedicado ao estado remoto Terraform."
  type        = string
  default     = "rg-swapshelf-tfstate"
}

variable "storage_account_name" {
  description = "Nome globalmente único da Storage Account."
  type        = string
}

variable "container_name" {
  description = "Nome do Blob Container para o estado Terraform."
  type        = string
  default     = "tfstate"
}