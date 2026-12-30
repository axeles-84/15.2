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

Веб-страница на ВМ через балансировщик:

<video controls autoplay loop muted playsinline width="100%">
  <source src="https://github.com/axeles-84/15.2/raw/main/5.mp4" type="video/mp4">
  Ваш браузер не поддерживает видео.
</video>

Прямая ссылка на видео: [5.mp4](https://github.com/axeles-84/15.2/raw/main/5.mp4)

> ⚠️ **Важно про воспроизведение в GitHub Web:**
> GitHub может не проигрывать `.mp4` из репозитория прямо в README через `<video>` из-за санитайзера.
> Чтобы видео **гарантированно проигрывалось inline на странице GitHub**:
> 1. Нажмите **Edit** в README на GitHub.
> 2. Перетащите файл `5.mp4` в окно редактора.
> 3. GitHub вставит ссылку вида `https://github.com/user-attachments/assets/xxxxxxxx`.
> 4. Замените `src="..."` в теге `<video>` на эту ссылку.
> Ограничение GitHub для видео-вложений — **10 МБ**.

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
