# ---------------------------------------------------------------------------
# Ключевые параметры развёрнутого контура
# ---------------------------------------------------------------------------

output "network_id" {
  description = "Идентификатор VPC-сети"
  value       = yandex_vpc_network.net.id
}

output "subnet_id" {
  description = "Идентификатор подсети"
  value       = yandex_vpc_subnet.subnet.id
}

output "disk_id" {
  description = "Идентификатор загрузочного диска"
  value       = yandex_compute_disk.boot.id
}

output "vm_id" {
  description = "Идентификатор виртуальной машины"
  value       = yandex_compute_instance.vm.id
}

output "vm_internal_ip" {
  description = "Внутренний IP-адрес виртуальной машины"
  value       = yandex_compute_instance.vm.network_interface[0].ip_address
}

output "vm_public_ip" {
  description = "Публичный IP-адрес виртуальной машины (NAT)"
  value       = yandex_compute_instance.vm.network_interface[0].nat_ip_address
}

output "ssh_command" {
  description = "Команда подключения к виртуальной машине"
  value       = "ssh ${var.ssh_user}@${yandex_compute_instance.vm.network_interface[0].nat_ip_address}"
}
