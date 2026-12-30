# Домашнее задание 15.2. Вычислительные мощности. Балансировщики нагрузки

## 📋 Описание

В рамках домашнего задания развёрнута инфраструктура в Yandex Cloud с помощью Terraform:

- **Object Storage**: бакет с изображением, доступным из интернета.
- **Instance Group**: группа из трёх ВМ с шаблоном LAMP (`image_id = fd827b91d99psvq5fjit`). На стартовой странице каждой ВМ размещена ссылка на изображение из бакета.
- **Network Load Balancer**: сетевой балансировщик, подключённый к группе ВМ, с проверкой состояния по HTTP.

## 🏗️ Архитектура

![Схема инфраструктуры](1.png)

![Группа ВМ в консоли](2.png)

![Балансировщик и целевая группа](3.png)

## 🎬 Демонстрация работы

Ниже приведено видео, демонстрирующее работу веб-страницы на ВМ через балансировщик.

<!-- 
  ВАЖНО: Замените URL ниже на ссылку, полученную после загрузки видео как вложения GitHub.
  Как получить ссылку:
  1. Откройте README.md в веб-редакторе GitHub (кнопка «Edit»).
  2. Перетащите файл 5.mp4 в окно редактора.
  3. GitHub вставит ссылку вида https://github.com/user-attachments/assets/xxxxx
  4. Скопируйте её и вставьте в атрибут src тега <video>.
-->

<video controls autoplay loop muted playsinline width="100%">
  <source src="https://github.com/user-attachments/assets/ВАШ_URL_ВИДЕО" type="video/mp4">
  Ваш браузер не поддерживает видео.
</video>

> **Примечание:** видео должно быть не более 10 МБ (ограничение GitHub для бесплатных репозиториев). Если файл больше, сконвертируйте его с помощью ffmpeg, например:
> ```bash
> ffmpeg -i 5.mp4 -vf scale=1280:720 -c:v libx264 -crf 26 -c:a aac -b:a 64k -movflags +faststart output.mp4
> ```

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
