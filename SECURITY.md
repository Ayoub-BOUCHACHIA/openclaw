# Security Policy

OpenClaw can execute commands and control a browser depending on the active profile. Follow these guidelines whenever deploying or exposing an instance.

## Core Guidelines

1. **Never Expose Port 18789 Directly**: The local development compose file (`docker-compose.yml`) bypasses authentication by default. Never expose port `18789` or `18791` directly to the public internet.
2. **Use Encrypted Tunnels or a Reverse Proxy**: For remote access, place OpenClaw behind [Cloudflare Tunnel](https://www.cloudflare.com/products/tunnel/) or a TLS-terminating reverse proxy (such as Caddy, Nginx, or Traefik) and deploy with `docker-compose.remote.yml`.
3. **Protect Secrets**: Store API keys and `OPENCLAW_GATEWAY_TOKEN` only in `.env`, which is excluded by `.gitignore`. Never commit credentials to version control.
4. **Restrict Data Permissions**: The `openclaw_data/` directory stores configuration and session state. Restrict host permissions (`chmod 700 openclaw_data`).

## Development vs. Production Posture

| Control | Development (`docker-compose.yml`) | Production (`docker-compose.remote.yml`) |
|---------|------------------------------------|------------------------------------------|
| Network | `host` | `bridge` (explicit port bindings) |
| TLS | Localhost only | Mandatory via tunnel or reverse proxy |
| Authentication | Optional (`OPENCLAW_BYPASS_AUTH=true`) | Mandatory (`OPENCLAW_BYPASS_AUTH=false` + token) |
| Exposure | `localhost` only | Encrypted tunnel or authenticated proxy |

## Reporting a Vulnerability

- **Deployment configuration issues**: Open an issue on this repository with reproduction details.
- **OpenClaw application vulnerabilities**: Report directly to the upstream [OpenClaw repository](https://github.com/openclaw/gateway-server).
