# Configuration Guide

OpenClaw is configured through two layers: environment variables in `.env` and a JSON profile at `openclaw_data/openclaw.json`.

## Environment Variables

Run `make setup` to generate `.env` from `.env.template`. Edit `.env` to supply the API keys required by your chosen profile:

| Variable | Description |
|----------|-------------|
| `MOONSHOT_API_KEY` | API key for Moonshot AI (Kimi models). |
| `OPENROUTER_API_KEY` | API key for OpenRouter multi-model routing. |
| `GOOGLE_API_KEY` | API key for Google AI Studio. |
| `OPENCLAW_BYPASS_AUTH` | Set to `true` for local development only; must be `false` in remote deployments. |
| `OPENCLAW_GATEWAY_TOKEN` | Required authentication token when running `docker-compose.remote.yml`. |
| `NODE_TLS_REJECT_UNAUTHORIZED` | Controls Node.js TLS certificate verification (`1` recommended; `0` disables verification). |

Never commit `.env` to version control.

## Configuration Profiles

Pre-configured profiles are stored in the `profiles/` directory:

| Profile | File | Primary Model | Native Commands | Native Skills | Notes |
|---------|------|---------------|-----------------|---------------|-------|
| `default` | `profiles/default.json` | `moonshot/kimi-k2.5` | `auto` | `auto` | Default profile installed by `make setup`. |
| `kimi-dev` | `profiles/kimi-dev.json` | `moonshot/kimi-k2.5` | `auto` | `auto` | Full local development and debugging capabilities. |
| `kimi-chat` | `profiles/kimi-chat.json` | `moonshot/kimi-k2.5` | `off` | `off` | Restricted profile focused on general-purpose chat. |
| `kimi-browser` | `profiles/kimi-browser.json` | `moonshot/kimi-k2.5` | `off` | `auto` | Optimized for browser-based web research. |
| `openrouter` | `profiles/openrouter.json` | `openrouter/google/gemini-2.0-flash-001` | `auto` | `auto` | Routes requests through OpenRouter. |
| `gemini` | `profiles/gemini.json` | `openrouter/arcee-ai/trinity-mini:free` | `auto` | `auto` | Configured with free-tier OpenRouter fallback models. |

## Switching Profiles

Apply any profile using the `Makefile` helper and restart the container:

```bash
make use-profile PROFILE=kimi-chat
make restart
```

Alternatively, copy a profile manually:

```bash
cp profiles/kimi-browser.json openclaw_data/openclaw.json
make restart
```

## Creating a Custom Profile

1. Copy an existing profile from `profiles/` to `profiles/<your-profile>.json`.
2. Adjust the `commands`, `gateway`, or `agents.defaults.model` fields as needed.
3. Ensure no secrets or API keys are hardcoded in the JSON file.
4. Apply it with `make use-profile PROFILE=<your-profile>`.
