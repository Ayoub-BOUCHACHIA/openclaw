# Contributing

Contributions to improve this OpenClaw Docker deployment are welcome.

## Ways to Contribute

- **Bug Reports and Improvements**: Open an issue describing the problem, expected behavior, and environment details.
- **Configuration Profiles**: Submit a pull request adding a new sanitized JSON profile under `profiles/` (for example, `profiles/<name>.json`) and document it in `docs/configuration.md` and `README.md`.
- **Documentation**: Clarify setup steps, troubleshooting notes, or deployment guides under `docs/`.

## Pull Request Process

1. Fork the repository and create a feature branch from `main`.
2. Verify your changes locally:
   ```bash
   make setup
   make run
   make logs-live
   ```
3. Ensure no secrets, API keys, `.env` files, or `openclaw_data/` contents are included in your commits.
4. Update relevant documentation if you add or modify profiles, environment variables, or `Makefile` targets.
5. Open a pull request with a clear summary of your changes.
