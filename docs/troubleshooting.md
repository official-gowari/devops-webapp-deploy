# Troubleshooting Incident: HTTP 502 Bad Gateway

## 1. Deliberate Fault
Stopped the backend systemd service (`sudo systemctl stop devops-webapp`) while Nginx remained running.

## 2. Symptoms
`curl -i http://localhost/health` returned `HTTP/1.1 502 Bad Gateway`.

## 3. Diagnosis
- `sudo systemctl status devops-webapp` showed `inactive (dead)`.
- `ss -tulpn | grep :5000` returned no listener on port 5000.
- `/var/log/nginx/error.log` logged `Connection refused` while connecting to upstream `127.0.0.1:5000`.

## 4. Resolution
Restarted the service (`sudo systemctl start devops-webapp`). Verified recovery with `curl -i http://localhost/health` returning `200 OK`.
