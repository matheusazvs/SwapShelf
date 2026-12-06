variable "resource_group_name" {
  description = "Resource Group da máquina virtual."
  type        = string
}

variable "location" {
  description = "Região Azure da máquina virtual."
  type        = string
}

variable "vm_size" {
  description = "Tamanho da máquina virtual."
  type        = string
}

variable "vm_zone" {
  description = "Zona de disponibilidade da máquina virtual."
  type        = string
}

variable "admin_username" {
  description = "Utilizador administrador da máquina virtual."
  type        = string
}

variable "ssh_public_key_path" {
  description = "Caminho para a chave SSH pública."
  type        = string
}

variable "subnet_id" {
  description = "ID da subnet pública onde ficará a VM."
  type        = string
}

variable "disk_id" {
  description = "ID do disco gerido que será ligado à VM."
  type        = string
}

variable "compose_file_content" {
  description = "Contenido del archivo Docker Compose para el despliegue de la aplicación."
  type        = string
}