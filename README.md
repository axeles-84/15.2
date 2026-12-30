# Домашнее задание 15.2. Вычислительные мощности. Балансировщики нагрузки

## 📋 Описание

В рамках домашнего задания развёрнута инфраструктура в Yandex Cloud с помощью Terraform:

- **Object Storage**: бакет с изображением, доступным из интернета.
- **Instance Group**: группа из трёх ВМ с шаблоном LAMP (`image_id = fd827b91d99psvq5fjit`).
- **Network Load Balancer**: сетевой балансировщик, подключённый к группе ВМ, с проверкой состояния по HTTP.

## 🏗️ Архитектура

![Схема инфраструктуры](https://raw.githubusercontent.com/axeles-84/15.2/main/1.png)

![Группа ВМ в консоли](https://raw.githubusercontent.com/axeles-84/15.2/main/2.png)

![Балансировщик и целевая группа](https://raw.githubusercontent.com/axeles-84/15.2/main/3.png)

## 🎬 Демонстрация работы

<video controls autoplay loop muted playsinline width="100%">
  <source src="https://media.githubusercontent.com/media/axeles-84/15.2/main/5-9gysv1.webm" type="video/webm">
  <source src="https://github.com/axeles-84/15.2/raw/main/5-9gysv1.webm" type="video/webm">
  Ваш браузер не поддерживает видео.
</video>

Прямая ссылка: [5-9gysv1.webm](https://github.com/axeles-84/15.2/blob/main/5-9gysv1.webm)

## 📂 Файлы конфигурации

| Файл | Назначение |
|---|---|
| `providers.tf` | Провайдер `yandex-cloud/yandex` |
| `variables.tf` | Переменные (`folder_id`, `service_account_id` и др.) |
| `vpc.tf` | Сеть и публичная подсеть |
| `storage.tf` | Бакет Object Storage и загрузка изображения |
| `instance_group.tf` | Группа ВМ LAMP |
| `load_balancer.tf` | Сетевой балансировщик |
| `outputs.tf` | Выводы (URL изображения, IP балансировщика) |
| `terraform.tfvars` | Значения переменных |

## 🚀 Развёртывание

```bash
terraform init -upgrade
terraform validate
terraform apply
