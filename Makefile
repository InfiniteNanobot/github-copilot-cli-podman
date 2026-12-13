.PHONY: build up down restart logs shell clean prune help

# Container runtime (docker or podman)
CONTAINER_RUNTIME ?= docker
IMAGE_NAME := github-copilot-cli
IMAGE_TAG := 1.0.116
CONTAINER_NAME := github-copilot-cli

# Detect compose command
ifeq ($(CONTAINER_RUNTIME),podman)
	COMPOSE_CMD := podman-compose
	EXEC_CMD := podman exec
	RMI_CMD := podman rmi
	PRUNE_CMD := podman system prune -f
else
	# Try docker compose (new) first, fallback to docker-compose (old)
	COMPOSE_CMD := $(shell docker compose version >/dev/null 2>&1 && echo "docker compose" || echo "docker-compose")
	EXEC_CMD := docker exec
	RMI_CMD := docker rmi
	PRUNE_CMD := docker system prune -f
endif

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Container runtime: $(CONTAINER_RUNTIME) (set CONTAINER_RUNTIME=podman or docker)'
	@echo 'Compose command: $(COMPOSE_CMD)'
	@echo ''
	@echo 'Available targets:'
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

build: ## Build the Docker/Podman image
	$(COMPOSE_CMD) build

up: ## Start the container
	$(COMPOSE_CMD) up -d

down: ## Stop the container
	$(COMPOSE_CMD) down

restart: down up ## Restart the container

logs: ## Show container logs
	$(COMPOSE_CMD) logs -f

shell: ## Open a shell in the running container
	$(EXEC_CMD) -it $(CONTAINER_NAME) bash

clean: down ## Remove container and image
	$(RMI_CMD) $(IMAGE_NAME):$(IMAGE_TAG) 2>/dev/null || true

prune: ## Remove all unused containers, networks, and images
	$(PRUNE_CMD)

rebuild: clean build ## Rebuild the image from scratch

.DEFAULT_GOAL := help
