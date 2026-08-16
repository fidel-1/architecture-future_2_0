# Task4 — ключевые параметры созданной инфраструктуры

output "network_id" {
  description = "ID облачной сети"
  value       = yandex_vpc_network.main.id
}

output "subnet_id" {
  description = "ID подсети"
  value       = yandex_vpc_subnet.main.id
}

output "nat_gateway_id" {
  description = "ID NAT-шлюза"
  value       = yandex_vpc_gateway.nat.id
}

output "portal_public_ip" {
  description = "Публичный IP VM портала самообслуживания"
  value       = yandex_compute_instance.portal.network_interface[0].nat_ip_address
}

output "portal_internal_ip" {
  description = "Внутренний IP VM портала"
  value       = yandex_compute_instance.portal.network_interface[0].ip_address
}

output "data_internal_ip" {
  description = "Внутренний IP VM платформы данных (публичного нет — выход через NAT)"
  value       = yandex_compute_instance.data.network_interface[0].ip_address
}

output "data_disk_id" {
  description = "ID дополнительного диска данных"
  value       = yandex_compute_disk.data.id
}
