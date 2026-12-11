# OpenClaw Docker Setup

<p align="left">
  <a href="https://github.com/openclaw/openclaw">
    <img src="https://img.shields.io/badge/OpenClaw-Official-111827?style=for-the-badge&logo=github&logoColor=white" alt="OpenClaw" />
  </a>
  <a href="https://www.docker.com/">
    <img src="https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white" alt="Docker" />
  </a>
  <a href="https://platform.moonshot.ai/">
    <img src="https://img.shields.io/badge/Moonshot_AI-Kimi_k2.5-0F172A?style=for-the-badge" alt="Moonshot AI Kimi" />
  </a>
  <a href="https://openrouter.ai/">
    <img src="https://img.shields.io/badge/OpenRouter-Multi--Model-6366F1?style=for-the-badge" alt="OpenRouter" />
  </a>
  <a href="https://ai.google.dev/">
    <img src="https://img.shields.io/badge/Google-Gemini-4285F4?style=for-the-badge&logo=googlegemini&logoColor=white" alt="Google Gemini" />
  </a>
</p>

Production-ready Docker deployment configuration for [OpenClaw](https://github.com/openclaw/openclaw), supporting Moonshot AI (Kimi), OpenRouter, and Google AI Studio models. Designed for local development, browser automation, and hardened remote deployments.

## Repository Structure

```text
.
├── docs/
│   ├── architecture.md         # Services, ports, persistence, and networking
│   ├── configuration.md        # Environment variables and profile reference
│   └── remote-deployment.md    # Hardened remote setup, tunnels, and maintenance
├── profiles/
│   ├── default.json            # Default profile installed by make setup
│   ├── gemini.json             # Free-tier OpenRouter fallback configuration
│   ├── kimi-browser.json       # Browser automation and web research profile
│   ├── kimi-chat.json          # General-purpose chat profile
│   ├── kimi-dev.json           # Full development and debugging profile
│   └── openrouter.json         # OpenRouter multi-model profile
├── .env.template               # Environment variable template
├── docker-compose.yml          # Local development stack (host network)
├── docker-compose.remote.yml   # Remote/production stack (bridge network, auth enabled)
├── Makefile                    # Common operational commands
├── CONTRIBUTING.md             # Contribution guidelines
└── SECURITY.md                 # Security policy and hardening guidelines
```

## Prerequisites

- Docker Engine 24+ and Docker Compose v2
- `make` (optional, for shortcut commands)
- An API key for at least one supported provider (Moonshot AI, OpenRouter, or Google AI Studio)

## Quick Start

1. Clone the repository and initialize local configuration:
   ```bash
   git clone https://github.com/Ayoub-BOUCHACHIA/openclaw.git
   cd openclaw
   make setup
   ```
2. Edit `.env` and add your provider API key (for example, `MOONSHOT_API_KEY`).
3. Start OpenClaw in local development mode:
   ```bash
   make run
   ```
4. Open the Control UI at [http://localhost:18789](http://localhost:18789).

## Configuration Profiles

Pre-configured profiles live in [`profiles/`](profiles/). Switch profiles at any time and restart the container:

```bash
make use-profile PROFILE=kimi-chat
make restart
```

| Profile | File | Intended Use |
|---------|------|--------------|
| `default` | `profiles/default.json` | Standard Kimi k2.5 setup installed by `make setup`. |
| `kimi-dev` | `profiles/kimi-dev.json` | Local development with native commands and skills enabled. |
| `kimi-chat` | `profiles/kimi-chat.json` | General-purpose assistant with native commands disabled. |
| `kimi-browser` | `profiles/kimi-browser.json` | Automated web research and browser control. |
| `openrouter` | `profiles/openrouter.json` | Multi-model routing via OpenRouter. |
| `gemini` | `profiles/gemini.json` | Free-tier OpenRouter fallback chain. |

See [docs/configuration.md](docs/configuration.md) for full environment variable and profile details.

## Development vs. Remote Deployment

| Aspect | Development (`make run`) | Remote / Production (`make run-remote`) |
|--------|--------------------------|-----------------------------------------|
| Compose File | `docker-compose.yml` | `docker-compose.remote.yml` |
| Network Mode | `host` | `bridge` (explicit ports `18789`, `18791`) |
| Authentication | Bypassed by default | Mandatory (`OPENCLAW_GATEWAY_TOKEN`) |
| Transport Security | Localhost only | Encrypted tunnel or TLS reverse proxy |

> [!CAUTION]
> Never expose port `18789` directly to the public internet. Use an encrypted tunnel (such as Cloudflare Tunnel) or a TLS-terminating reverse proxy for remote access. See [docs/remote-deployment.md](docs/remote-deployment.md) and [SECURITY.md](SECURITY.md).

## Makefile Commands

Run `make help` to list all available targets:

- `make setup` — Initialize `.env` and `openclaw_data/openclaw.json`
- `make run` — Start the local development stack
- `make run-remote` — Start the remote/production stack
- `make stop` — Stop and remove running containers
- `make restart` — Restart running containers
- `make use-profile PROFILE=<name>` — Copy a profile from `profiles/` into `openclaw_data/openclaw.json`
- `make logs` / `make logs-live` — Stream container logs
- `make shell` — Open a bash shell inside the running container
- `make backup` — Create a timestamped `.tar.gz` archive of `openclaw_data/`
- `make update` — Pull the latest image and recreate the container
- `make clean` — Stop containers and remove `openclaw_data/`

## Documentation

- [Architecture](docs/architecture.md)
- [Configuration Guide](docs/configuration.md)
- [Remote and Production Deployment](docs/remote-deployment.md)
- [Security Policy](SECURITY.md)
- [Contributing](CONTRIBUTING.md)
