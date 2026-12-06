variable "location" {
  description = "Região Azure onde a infraestrutura será criada."
  type        = string
  default     = "spaincentral"
}

variable "resource_group_name" {
  description = "Nome do Resource Group do SwapShelf."
  type        = string
  default     = "rg-swapshelf-hito3"
}

variable "vm_size" {
  description = "Tamanho da máquina virtual."
  type        = string
  default     = "Standard_B2s_v2"
}

variable "vm_zone" {
  description = "Zona de disponibilidade da máquina virtual."
  type        = string
  default     = "2"
}

variable "admin_username" {
  description = "Utilizador administrador da máquina virtual."
  type        = string
  default     = "swapshelfadmin"
}

variable "ssh_public_key_path" {
  description = "Caminho para a chave SSH pública."
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Endereço IP público autorizado a aceder por SSH."
  type        = string
}