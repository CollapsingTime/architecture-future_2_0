# ---------------------------------------------------------------------------
# Входные переменные. Значения задаются в terraform.tfvars.
# путь к JSON-ключу сервисного аккаунта передаётся отдельно, сам файл лежит вне репозитория.
# ---------------------------------------------------------------------------

# ----- Доступ к облаку -----

variable "cloud_id" {
  description = "Идентификатор облака Yandex Cloud"
  type        = string
}

variable "folder_id" {
  description = "Идентификатор каталога, в котором создаются ресурсы"
  type        = string
}

variable "service_account_key_file" {
  description = "Путь к JSON-файлу авторизованного ключа сервисного аккаунта"
  type        = string
  default     = null
}

# ----- Общие параметры -----

variable "zone" {
  description = "Зона доступности Yandex Cloud"
  type        = string
  default     = "ru-central1-a"
}

variable "project_name" {
  description = "Короткое имя проекта: основа префикса имён ресурсов"
  type        = string
  default     = "sprint11-task4"
}

variable "subnet_cidr" {
  description = "IPv4 CIDR-блок подсети"
  type        = list(string)
  default     = ["10.10.1.0/24"]
}

# ----- Виртуальная машина -----

variable "vm_name" {
  description = "Имя виртуальной машины"
  type        = string
  default     = "sprint11-task4-vm"
}

variable "vm_cores" {
  description = "Количество виртуальных ядер CPU (vCPU)"
  type        = number
  default     = 2
}

variable "vm_memory" {
  description = "Объём оперативной памяти (ГБ)"
  type        = number
  default     = 4
}

variable "core_fraction" {
  description = "Гарантированная доля vCPU (%)"
  type        = number
  default     = 100
}

variable "disk_size" {
  description = "Размер загрузочного диска (ГБ)"
  type        = number
  default     = 20
}

variable "disk_type" {
  description = "Тип сетевого диска: network-hdd или network-ssd"
  type        = string
  default     = "network-hdd"

  validation {
    condition     = contains(["network-hdd", "network-ssd"], var.disk_type)
    error_message = "disk_type может быть только network-hdd или network-ssd."
  }
}

variable "platform_id" {
  description = "Платформа процессоров виртуальной машины"
  type        = string
  default     = "standard-v3"
}

variable "image_family" {
  description = "Семейство публичного образа операционной системы"
  type        = string
  default     = "ubuntu-2204-lts"
}

# ----- Доступ -----

variable "ssh_user" {
  description = "Пользователь ОС, которому прописывается SSH-ключ"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key_path" {
  description = "Путь к публичной части SSH-ключа"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}
