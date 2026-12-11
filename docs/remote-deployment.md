# Remote and Production Deployment

This guide covers running OpenClaw securely in remote or production environments using `docker-compose.remote.yml`.

## Prerequisites

- Docker and Docker Compose v2
- A strong, randomly generated `OPENCLAW_GATEWAY_TOKEN`
- An HTTPS reverse proxy or tunnel (such as Cloudflare Tunnel)

## Deployment Steps

1. Initialize the workspace if you have not already:
   ```bash
   make setup
   ```
2. Edit `.env` and set your provider API keys along with a gateway token:
   ```env
   OPENCLAW_GATEWAY_TOKEN=replace-with-a-strong-random-token
   ```
3. Restrict permissions on the local data directory:
   ```bash
   chmod 700 openclaw_data
   ```
4. Start the remote stack:
   ```bash
   make run-remote
   ```
5. Verify container health:
   ```bash
   docker ps
   make logs-live
   ```

## Secure Remote Access

Do not expose port `18789` or `18791` directly to the public internet. Place OpenClaw behind an encrypted tunnel or reverse proxy with TLS termination:

- **Cloudflare Tunnel**: Route an authenticated HTTPS hostname to `http://localhost:18789` without opening inbound firewall ports.
- **Reverse Proxy (Caddy / Nginx / Traefik)**: Terminate TLS on port `443`, proxy WebSocket and HTTP traffic to `127.0.0.1:18789`, and restrict access by IP or identity provider.

## Maintenance

### Backups

Create a timestamped archive of `openclaw_data/` before upgrades:

```bash
make backup
```

### Updates

Pull the latest container image and recreate the container:

```bash
docker compose -f docker-compose.remote.yml pull
docker compose -f docker-compose.remote.yml up -d
```
