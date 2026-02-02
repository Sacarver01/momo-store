# Ключ и cloud-config
variable "ssh_keys" {
  description = "SSH public key for users"
  type        = string
  sensitive   = true
}

variable "user_data" {
  description = "Cloud-init user-data"
  type        = string
  default     = "~/yandex/git/momo-store/terraform/user-data.yaml"
  sensitive   = true
}

# Сетевой интерфейс
variable "network_interface" {
  description = "Network interface on VM"
  type        = string
  default     = "e2lbffkdvqihc724qobl"
}

variable "network_nat" {
  description = "Is NAT?"
  type        = string
  default     = "true"
}

# Диск
variable "disk_id" {
  description = "Boot disk on VM"
  type        = string
  default     = "epd8cbevbcpsgiknfhsh"
}

# Конфигурация вирутальной машины
variable "instance_name" {
  description = "ID of VM"
  type        = string
  default     = "std-int-006-12-diploma"
}

variable "platform_id" {
  description = "ID of platform"
  type        = string
  default     = "standard-v3"
}

variable "instance_zone" {
  description = "ID of VM"
  type        = string
  default     = "ru-central1-b"
}

# Конфигурация ресурсов
variable "resources_cores" {
  description = "Number of cores"
  type        = string
  default     = "2"
}

variable "resources_memory" {
  description = "Number of cores"
  type        = string
  default     = "4"
}