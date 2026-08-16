# Task4 — переменные инфраструктуры «Будущее 2.0»

variable "cloud_id" {
  description = "ID облака Yandex Cloud"
  type        = string
}

variable "folder_id" {
  description = "ID каталога (folder) в облаке"
  type        = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-a"
}

variable "project" {
  description = "Префикс имён ресурсов"
  type        = string
  default     = "future20"
}

variable "subnet_cidr" {
  description = "CIDR подсети"
  type        = string
  default     = "10.20.0.0/24"
}

variable "admin_cidr" {
  description = "CIDR, с которого разрешён SSH (администраторы)"
  type        = string
  default     = "0.0.0.0/0" # в проде сузить до корпоративной сети/VPN
}

variable "ssh_public_key_path" {
  description = "Путь к публичному SSH-ключу для доступа на VM"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

# --- VM портала самообслуживания ---
variable "portal_cores" {
  description = "vCPU VM портала"
  type        = number
  default     = 2
}

variable "portal_memory" {
  description = "RAM VM портала, ГБ"
  type        = number
  default     = 4
}

variable "portal_disk_size" {
  description = "Загрузочный диск VM портала, ГБ"
  type        = number
  default     = 30
}

# --- VM платформы данных ---
variable "data_cores" {
  description = "vCPU VM данных"
  type        = number
  default     = 4
}

variable "data_memory" {
  description = "RAM VM данных, ГБ"
  type        = number
  default     = 8
}

variable "data_boot_disk_size" {
  description = "Загрузочный диск VM данных, ГБ"
  type        = number
  default     = 50
}

variable "data_disk_size" {
  description = "Дополнительный диск под данные (озеро/витрины), ГБ"
  type        = number
  default     = 100
}
