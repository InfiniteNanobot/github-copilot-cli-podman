# github-copilot-cli-podman

This repository provides a setup to run the GitHub Copilot CLI, Jujutsu `jj-cli`, and Ruby safely and easily inside a Docker or Podman container. You can use the full functionality of these tools in an isolated environment without cluttering your host system.

## Features

- **Isolated Environment**: Encapsulates the GitHub Copilot CLI, Jujutsu (`jj-cli`), Ruby, and their dependencies (Deno, Cargo) within a container.
- **Portability**: Replicate the setup easily on any machine using Docker or Podman.
- **Makefile Integration**: Use a unified `Makefile` for building, starting, stopping, and accessing the container using either Docker or Podman seamlessly.

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) with `docker compose` OR [Podman](https://podman.io/) with `podman-compose`
- `make` utility

## Quick Start

1. Clone this repository and navigate to the directory.
   ```bash
   git clone https://gitlab.com/InfiniteNanobot/github-copilot-cli-podman.git
   cd github-copilot-cli-podman
   ```

2. Start the container in the background. The `Makefile` automatically detects your container runtime, but you can override it using `CONTAINER_RUNTIME=podman` or `CONTAINER_RUNTIME=docker` if needed.
   ```bash
   make up
   ```

3. Verify that the necessary CLIs are working correctly by opening a shell in the container:
   ```bash
   make shell
   ```
   Once inside the container, you can check the versions of installed tools:
   ```bash
   copilot --version
   jj --version
   ruby --version
   ```

4. You can start the interactive mode of GitHub Copilot CLI inside the container:
   ```bash
   copilot
   ```

## Usage

### Managing the Container lifecycle

To build the image:
```bash
make build
```

To start the container:
```bash
make up
```

To stop the container:
```bash
make down
```

### Accessing the Shell

To execute commands directly or interact with the environment:
```bash
make shell
```

### Viewing Logs

```bash
make logs
```

### Troubleshooting and Cleanup

If you want to completely clean up the container and image:
```bash
make clean
```
And to prune unused resources:
```bash
make prune
```

## Customization and Development

You can edit the `Containerfile` to change the Deno version (via `DENO_VERSION`), Ruby version (via `RUBY_VERSION`), or adjust the installed tools. To upgrade or downgrade the GitHub Copilot CLI, you can change the `COPILOT_CLI_VERSION` build argument.
