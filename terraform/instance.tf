resource "yandex_compute_instance" "existing" {
  name        = var.instance_name
  platform_id = var.platform_id
  zone        = var.instance_zone

  resources {
    cores  = var.resources_cores
    memory = var.resources_memory
  }

  boot_disk {
    disk_id = var.disk_id
  }

  network_interface {
    subnet_id = var.network_interface
    nat       = var.network_nat
  }

  metadata = {
    "ssh-keys"              = var.ssh_keys
    "install-unified-agent" = "0"
    "serial-port-enable"    = "1"
  }
}