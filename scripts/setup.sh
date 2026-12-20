#!/usr/bin/env bash
set -euo pipefail

APP_DIR="/opt/devops-webapp"

echo "[1/4] Updating packages and installing dependencies..."
sudo apt-get update -y
sudo apt-get install -y python3 python3-venv python3-pip nginx ufw curl

echo "[2/4] Setting up Python virtual environment..."
cd "$APP_DIR"
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
if [ -f requirements.txt ]; then
    pip install -r requirements.txt
else
    pip install flask gunicorn python-dotenv
fi

echo "[3/4] Applying systemd and Nginx configurations..."
sudo cp "$APP_DIR/config/devops-webapp.service" /etc/systemd/system/devops-webapp.service 2>/dev/null || true
sudo systemctl daemon-reload
sudo systemctl enable --now devops-webapp
sudo nginx -t && sudo systemctl reload nginx

echo "[4/4] Verifying application health..."
curl -fsS http://localhost/health && echo -e "\nSetup complete!"
