#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="/opt/devops-webapp/logs/health_check.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/health || echo "000")
CPU_LOAD=$(uptime | awk -F'load average:' '{print $2}' | xargs)
MEM_USED=$(free -m | awk 'NR==2{printf "%s/%sMB (%.1f%%)", $3,$2,$3*100/$2}')
DISK_USED=$(df -h / | awk 'NR==2{print $5}')

mkdir -p "$(dirname "$LOG_FILE")"

if [ "$HTTP_STATUS" -eq 200 ]; then
    echo "[$TIMESTAMP] OK | HTTP:$HTTP_STATUS | CPU_LOAD:$CPU_LOAD | MEM:$MEM_USED | DISK:$DISK_USED" >> "$LOG_FILE"
else
    echo "[$TIMESTAMP] ALERT | HTTP:$HTTP_STATUS | Restarting devops-webapp..." >> "$LOG_FILE"
    sudo systemctl restart devops-webapp
fi
