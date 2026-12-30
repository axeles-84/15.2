resource "yandex_storage_bucket" "lamp_bucket" {
  bucket    = "axeles-84-15-2-bucket"
  folder_id = var.folder_id

  anonymous_access_flags {
    read        = true
    list        = false
    config_read = true
  }
}

resource "yandex_storage_object" "picture" {
  bucket       = yandex_storage_bucket.lamp_bucket.bucket
  key          = "lamp-picture.jpg"
  source       = "./lamp-picture.jpg"
  content_type = "image/jpeg"
  acl          = "public-read"
}