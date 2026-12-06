variable "resource_group_name" {
  description = "Resource Group onde o disco será criado."
  type        = string
}

variable "location" {
  description = "Região Azure onde o disco será criado."
  type        = string
}

variable "vm_zone" {
  description = "Zona de disponibilidade da VM à qual o disco será ligado."
  type        = string
}