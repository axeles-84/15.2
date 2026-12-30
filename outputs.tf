output "bucket_image_url" {
  value = "https://storage.yandexcloud.net/${yandex_storage_bucket.lamp_bucket.bucket}/${yandex_storage_object.picture.key}"
}

output "load_balancer_ip" {
  value = one([
    for listener in yandex_lb_network_load_balancer.lamp_nlb.listener : [
      for spec in listener.external_address_spec : spec.address
    ] if listener.name == "http-listener"
  ])
}