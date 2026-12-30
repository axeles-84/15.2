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

<!-- 
  ВАРИАНТ 1 (GIF из репозитория — работает сразу):
  Закоммитьте 5.gif в репозиторий и раскомментируйте строку ниже.
-->

![Демонстрация работы](https://raw.githubusercontent.com/axeles-84/15.2/main/5.gif)

<!-- 
  ВАРИАНТ 2 (MP4-вложение GitHub):
  1. Сконвертируйте видео в MP4 (H.264).
  2. В веб-редакторе README перетащите 5.mp4 в окно текста.
  3. Вставьте полученный URL в src тега <video> ниже (без тега <source>).
-->

<!--
<video controls autoplay loop muted playsinline width="100%" src="https://github.com/user-attachments/assets/ВАШ_UUID_MP4"></video>
-->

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
