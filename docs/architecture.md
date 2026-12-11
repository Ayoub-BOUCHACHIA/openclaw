# Architecture

This document describes the services, ports, storage layout, and networking modes used by this OpenClaw Docker deployment.

## Services and Ports

OpenClaw runs as a single container that exposes the following interfaces:

| Service | Port | Protocol | Purpose |
|---------|------|----------|---------|
| Dashboard and Gateway | `18789` | HTTP / WebSocket | Control UI for chat, agent management, and core gateway WebSocket communication. |
| CDP Relay / Browser Control | `18791` | HTTP / CDP | Chrome DevTools Protocol relay allowing agents to control a browser instance. |

## Persistence

All runtime state, configuration, and session data are stored on the host in `./openclaw_data` and mounted into the container at `/home/node/.openclaw`:

```text
./openclaw_data/
  └── openclaw.json    # Active runtime configuration copied from profiles/
```

The `openclaw_data/` directory is excluded from version control via `.gitignore`. Use `make backup` to create timestamped `.tar.gz` archives before upgrading or changing configurations.

## Networking Modes

Two Docker Compose files are provided to separate local development from remote or production deployments:

### Development (`docker-compose.yml`)

- Uses `network_mode: host` for direct local access without port-mapping overhead.
- Uses image `ghcr.io/openclaw/openclaw:latest`.
- Defaults `OPENCLAW_BYPASS_AUTH` to `true` for convenience on `localhost`.

### Remote / Production (`docker-compose.remote.yml`)

- Uses Docker `bridge` networking with explicit port bindings (`18789` and `18791`).
- Uses image `ghcr.io/openclaw/gateway-server:latest`.
- Enforces `OPENCLAW_BYPASS_AUTH="false"` and requires `OPENCLAW_GATEWAY_TOKEN`.
- Configures a container healthcheck against `http://localhost:18791` every 30 seconds.
