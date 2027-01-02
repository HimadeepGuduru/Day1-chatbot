#!/usr/bin/env bash
set -euo pipefail

echo "Setup started"

# 1. TOOL: install Docker only if it is missing
if command -v docker >/dev/null 2>&1; then
  echo "Docker already installed, skipping"
else
  echo "Installing Docker"
  sudo apt-get update
  sudo apt-get install -y docker.io git
fi
sudo systemctl enable --now docker

# 2. CODE: download it the first time, update it after that
APP_DIR="/opt/shopease"
if [ -d "$APP_DIR/.git" ]; then
  echo "Code already here, updating"
  sudo git -C "$APP_DIR" pull
else
  echo "Downloading the code"
  sudo git clone https://github.com/HimadeepGuduru/Day1-chatbot.git "$APP_DIR"
fi

# 3. BUILD: pack the code into an image
echo "Building the image"
sudo docker build -t shopease:latest "$APP_DIR"

echo "Setup finished"
