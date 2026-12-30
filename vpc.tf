resource "yandex_vpc_network" "main" {
  name      = "main-network"
  folder_id = var.folder_id
}

resource "yandex_vpc_subnet" "public" {
  name           = "public-subnet-e"
  zone           = "ru-central1-e"
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = ["192.168.10.0/24"]
  folder_id      = var.folder_id
}