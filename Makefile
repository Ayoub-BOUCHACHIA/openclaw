# OpenClaw Docker Management

.PHONY: help setup run run-remote stop restart logs logs-live shell backup update clean use-profile

help:
	@echo "Available targets:"
	@echo "  setup        Initialize .env and openclaw_data with the default profile"
	@echo "  run          Start OpenClaw in development (host network) mode"
	@echo "  run-remote   Start OpenClaw in remote (bridge network) mode"
	@echo "  stop         Stop and remove running containers"
	@echo "  restart      Restart running containers"
	@echo "  logs         Follow all container logs"
	@echo "  logs-live    Follow the last 100 lines of container logs"
	@echo "  shell        Open an interactive bash shell inside the container"
	@echo "  backup       Create a timestamped archive of openclaw_data"
	@echo "  update       Pull the latest image and restart containers"
	@echo "  clean        Stop containers and remove openclaw_data"
	@echo "  use-profile  Apply a profile from profiles/ (e.g., make use-profile PROFILE=kimi-chat)"

setup:
	@echo "Initializing project structure..."
	mkdir -p ./openclaw_data
	@if [ ! -f .env ]; then \
		cp .env.template .env; \
		echo "Created .env from template. Please edit it with your API keys."; \
	fi
	@if [ ! -f ./openclaw_data/openclaw.json ]; then \
		cp profiles/default.json ./openclaw_data/openclaw.json; \
		echo "Created default openclaw_data/openclaw.json from profiles/default.json."; \
	fi

use-profile:
	@if [ -z "$(PROFILE)" ]; then \
		echo "Usage: make use-profile PROFILE=<name>"; \
		echo "Available profiles:"; \
		ls -1 profiles/ | sed 's/\.json$$/  /'; \
		exit 1; \
	fi
	@if [ ! -f "profiles/$(PROFILE).json" ]; then \
		echo "Error: profiles/$(PROFILE).json not found."; \
		exit 1; \
	fi
	mkdir -p ./openclaw_data
	cp "profiles/$(PROFILE).json" ./openclaw_data/openclaw.json
	@echo "Applied profile '$(PROFILE)' to ./openclaw_data/openclaw.json."

run:
	docker compose up -d

run-remote:
	docker compose -f docker-compose.remote.yml up -d

stop:
	docker compose down

restart:
	docker compose restart

logs:
	docker compose logs -f

logs-live:
	docker compose logs -f --tail 100

shell:
	docker compose exec openclaw bash

backup:
	@echo "Creating backup of openclaw_data..."
	@TIMESTAMP=$$(date +%Y%m%d_%H%M%S); \
	tar -czf backup_openclaw_data_$$TIMESTAMP.tar.gz ./openclaw_data; \
	echo "Backup created: backup_openclaw_data_$$TIMESTAMP.tar.gz"

update:
	docker compose pull
	docker compose up -d

clean:
	docker compose down
	@echo "Deleting openclaw_data directory..."
	rm -rf ./openclaw_data
	@echo "Cleaned up."
