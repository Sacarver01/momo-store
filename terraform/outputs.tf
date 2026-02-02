output "ip_address" {
  description = "Public IP адрес импортированной VM"
  value       = yandex_compute_instance.existing.network_interface[0].nat_ip_address
}