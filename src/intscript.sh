#!/usr/bin/env bash
set -e

GIT_USER_NAME="toxidreamer"
GIT_USER_EMAIL="ваш_email@example.com"

echo "=== 1. Обновление пакетов и установка базовых утилит ==="
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl git tree htop

echo "=== 2. Настройка Git ==="
git config --global user.name "$GIT_USER_NAME"
git config --global user.email "$GIT_USER_EMAIL"
git config --global init.defaultBranch main
git --version

echo "=== 3. Установка Docker и Docker Compose из репозитория Ubuntu ==="
sudo apt-get install -y docker.io docker-compose-v2

echo "=== 4. Настройка прав и запуск службы Docker ==="
sudo usermod -aG docker "$USER"
sudo service docker start || true

echo "=== 5. Проверка работы Docker ==="
sudo docker run --rm hello-world

echo "Установка успешно завершена!"
