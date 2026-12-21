# DevOps WebApp Deployment

Production Flask web app on Ubuntu Linux (VirtualBox) served by Gunicorn and Systemd behind an Nginx reverse proxy, hardened with UFW and key-only SSH, and monitored via Cron.

- **Status:** Production ready on `main` (`v1.0`)
- **Monitoring:** Automated every 5 minutes via Cron

## Architecture
`Client :80` -> `UFW` -> `Nginx (0.0.0.0:80)` -> `Gunicorn (127.0.0.1:5000)` -> `Flask (/health)`

## Repository Files
- `app/` - Flask app (`/health`) and `requirements.txt`
- `config/` - `.env.example`, Systemd unit, Nginx config, SSH hardening
- `scripts/` - `setup.sh` and `health_check.sh`
- `docs/troubleshooting.md` - `502 Bad Gateway` incident write-up

## Security & Monitoring
- **UFW:** Default deny incoming; allows `22/tcp`, `80/tcp`, `443/tcp` (port `5000` is loopback-only)
- **OpenSSH:** `PasswordAuthentication no`, `PubkeyAuthentication yes`, `PermitRootLogin no`
- **Cron:** `*/5 * * * * /opt/devops-webapp/scripts/health_check.sh`

## Verification
`sudo systemctl status devops-webapp nginx --no-pager && curl -i http://localhost/health`

## Git Workflow
- `feature/security` - SSH hardening and 502 docs (PR #1)
- `feature/automation` - `setup.sh`, `health_check.sh`, Cron (merged at `1323859` after `README.md` conflict fix)
- **Release tag:** `v1.0`
