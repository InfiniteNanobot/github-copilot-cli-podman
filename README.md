# github-copilot-cli-podman

This repository provides a setup to run the GitHub Copilot CLI safely and easily inside a Podman container. You can use the full functionality of the GitHub Copilot CLI in an isolated environment without cluttering your host system.

## Features

    Isolated Environment: Encapsulates the GitHub Copilot CLI and its dependencies within a container, minimizing the impact on your host system and keeping it clean.

    Portability: Easily replicate the same setup on any machine with Podman and the official Podman Compose installed.

    Simple Setup: Use a Containerfile and compose.yaml to build the entire environment with just a single podman compose up command.

## Prerequisites

    * Podman (version 4.0 or later is recommended)

## Quick Start

    Clone this repository and navigate to the directory.
    ```
    git clone https://gitlab.com/InfiniteNanobot/github-copilot-cli-podman.git
    cd github-copilot-cli-podman
    ```

    Build and start the container in the background.
    ```
    podman compose up -d
    ```
    Verify that the Github Copilot CLI is working correctly by running the following commands.
    ```
    podman compose exec github-copilot-cli copilot --version
    # should print: 1.0.9

    podman compose exec github-copilot-cli copilot
    ```
    This will start the interactive chat mode of the GitHub Copilot CLI inside the container.

## Usage
### Starting and Stopping the Container

    To start the container:
    ```
    podman compose up -d
    ```
    To stop the container:
    ```
    podman compose down
    ```

### Accessing the Shell

If you need to run commands directly inside the container, you can access its shell.
```
podman compose exec github-copilot-cli bash
```

### Customization and Development

You can edit the Containerfile to change the Deno version (via `DENO_VERSION`) or adjust the installed tools. To upgrade/downgrade GitHub Copilot CLI itself, you can change the `COPILOT_CLI_VERSION` build argument. The default version is `1.0.9`.

