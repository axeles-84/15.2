resource "yandex_compute_instance_group" "lamp_ig" {
  name               = "lamp-instance-group"
  folder_id          = var.folder_id
  service_account_id = var.service_account_id

  instance_template {
    platform_id = "standard-v3" # для ru-central1-e обычно нужна v2 или v3
    resources {
      cores  = 2
      memory = 2
    }
    boot_disk {
      initialize_params {
        image_id = "fd827b91d99psvq5fjit"
        size     = 5
      }
    }
    network_interface {
      network_id = yandex_vpc_network.main.id
      subnet_ids = [yandex_vpc_subnet.public.id] # подсеть в ru-central1-e
      nat        = false
    }
    metadata = {
      user-data = <<EOF
#cloud-config
users:
  - name: ubuntu
    groups: sudo
    shell: /bin/bash
    sudo: ALL=(ALL) NOPASSWD:ALL
    ssh_authorized_keys:
      - ${file("~/.ssh/id_ed25519.pub")}
runcmd:
  - systemctl enable --now apache2 || systemctl enable --now httpd || true
  - echo "<html><body><h1>LAMP Instance</h1><img src='https://storage.yandexcloud.net/${yandex_storage_bucket.lamp_bucket.bucket}/${yandex_storage_object.picture.key}' /></body></html>" > /var/www/html/index.html
EOF
    }
  }

  scale_policy {
    fixed_scale {
      size = 3
    }
  }

  allocation_policy {
    zones = ["ru-central1-e"] # зона, где создана подсеть
  }

  deploy_policy {
    max_unavailable = 1
    max_creating    = 1
    max_expansion   = 1
    max_deleting    = 1
  }

  load_balancer {
    target_group_name = "lamp-tg"
  }
}