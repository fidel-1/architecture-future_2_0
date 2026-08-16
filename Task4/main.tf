# Task4 — инфраструктура «Будущее 2.0» в Yandex Cloud (IaaS)
# Аутентификация провайдера: переменная окружения YC_TOKEN (IAM-токен или OAuth-токен).
# Токен НЕ хранится в конфигурации и не коммитится.

terraform {
  required_version = ">= 1.5"
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.130"
    }
  }
}

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

# Актуальный публичный образ Ubuntu 22.04 LTS из маркетплейса (без хардкода image_id)
data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

# ---------- Сеть ----------
resource "yandex_vpc_network" "main" {
  name = "${var.project}-network"
}

# NAT-шлюз: выход в интернет для VM без публичного IP
resource "yandex_vpc_gateway" "nat" {
  name = "${var.project}-nat-gateway"
  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "nat" {
  name       = "${var.project}-nat-route"
  network_id = yandex_vpc_network.main.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat.id
  }
}

resource "yandex_vpc_subnet" "main" {
  name           = "${var.project}-subnet-${var.zone}"
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.subnet_cidr]
  route_table_id = yandex_vpc_route_table.nat.id
}

# ---------- Группа безопасности ----------
resource "yandex_vpc_security_group" "main" {
  name       = "${var.project}-sg"
  network_id = yandex_vpc_network.main.id

  ingress {
    description    = "HTTPS к порталу"
    protocol       = "TCP"
    port           = 443
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description    = "SSH для администрирования"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description       = "Внутренний трафик в пределах группы безопасности"
    protocol          = "ANY"
    predefined_target = "self_security_group"
  }

  egress {
    description    = "Исходящий трафик (обновления, API облака)"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# ---------- VM портала самообслуживания ----------
resource "yandex_compute_instance" "portal" {
  name        = "${var.project}-portal-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = var.portal_cores
    memory = var.portal_memory
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = var.portal_disk_size
      type     = "network-ssd"
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.main.id
    security_group_ids = [yandex_vpc_security_group.main.id]
    nat                = true # публичный IP: портал доступен пользователям по HTTPS
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key_path)}"
  }
}

# ---------- VM платформы данных ----------
resource "yandex_compute_disk" "data" {
  name = "${var.project}-data-disk"
  zone = var.zone
  size = var.data_disk_size
  type = "network-ssd"
}

resource "yandex_compute_instance" "data" {
  name        = "${var.project}-data-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = var.data_cores
    memory = var.data_memory
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = var.data_boot_disk_size
      type     = "network-ssd"
    }
  }

  secondary_disk {
    disk_id     = yandex_compute_disk.data.id
    auto_delete = false # данные не должны удаляться вместе с VM
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.main.id
    security_group_ids = [yandex_vpc_security_group.main.id]
    nat                = false # без публичного IP; выход в интернет через NAT-шлюз
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key_path)}"
  }
}
