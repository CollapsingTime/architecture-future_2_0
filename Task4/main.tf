# ---------------------------------------------------------------------------
# «Будущее 2.0» — пилотный облачный контур (Задание 4, IaaS + Terraform).
#
# Terraform создаёт 4 ресурса:
#   сеть VPC, подсеть, загрузочный диск, виртуальную машина с публичным
#   адресом (one-to-one NAT).
#
# Ручная подготовка (см. diagram.png): облако и каталог, сервисный аккаунт
# и его JSON-ключ, пара SSH-ключей.
# ---------------------------------------------------------------------------

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.130.0"
    }
  }
}

provider "yandex" {
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
  zone                     = var.zone
  service_account_key_file = var.service_account_key_file
}

# Образ операционной системы
data "yandex_compute_image" "base" {
  family = var.image_family
}

# 1. Облачная сеть (VPC)
resource "yandex_vpc_network" "net" {
  name        = "${var.project_name}-net"
  description = "Изолированная сеть пилотного контура ${var.project_name}"
}

# 2. Подсеть в зоне доступности
resource "yandex_vpc_subnet" "subnet" {
  name           = "${var.project_name}-subnet"
  description    = "Подсеть пилотного контура ${var.project_name}"
  zone           = var.zone
  network_id     = yandex_vpc_network.net.id
  v4_cidr_blocks = var.subnet_cidr
}

# 3. Загрузочный диск (создаётся отдельно, чтобы пережить пересоздание ВМ)
resource "yandex_compute_disk" "boot" {
  name     = "${var.vm_name}-boot"
  type     = var.disk_type
  zone     = var.zone
  image_id = data.yandex_compute_image.base.id
  size     = var.disk_size
}

# 4. Виртуальная машина с публичным адресом (nat = true, one-to-one NAT)
resource "yandex_compute_instance" "vm" {
  name        = var.vm_name
  hostname    = var.vm_name
  platform_id = var.platform_id
  zone        = var.zone

  resources {
    cores         = var.vm_cores
    memory        = var.vm_memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot.id
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet.id
    nat       = true
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${trimspace(file(pathexpand(var.ssh_public_key_path)))}"
  }
}
