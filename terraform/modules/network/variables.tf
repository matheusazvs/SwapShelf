variable "resource_group_name" {
  description = "Resource Group onde a rede será criada."
  type        = string
}

variable "location" {
  description = "Região Azure onde a rede será criada."
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Endereço IP público autorizado a aceder à VM por SSH."
  type        = string
}