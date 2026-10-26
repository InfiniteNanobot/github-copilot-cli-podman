# AGENTS.md

## Project Overview

This repository provides a containerized environment for running the GitHub Copilot CLI. The container is based on AlmaLinux 9.4 and includes Deno plus the GitHub Copilot CLI itself.

## Repository Structure

- `Containerfile` — Container image definition (multi-stage build: Deno binary, tini, AlmaLinux base)
- `compose.yaml` — Container orchestration config (service name: `github-copilot-cli`)
- `Makefile` — Build/run shortcuts (supports both Docker and Podman via `CONTAINER_RUNTIME`)
- `_entry.sh` — Minimal entrypoint script (`exec "$@"`)
- `README.md` / `README_ja.md` — Documentation (English / Japanese)

## Version Policy

When updating the GitHub Copilot CLI version, **all three** of the following must be updated to the same version:

1. `COPILOT_CLI_VERSION` (ARG) in `Containerfile`
2. `image` tag in `compose.yaml`
3. `IMAGE_TAG` in `Makefile`

These values must always be kept in sync.

## Key Build Arguments (Containerfile)

| ARG                  | Purpose                        |
|----------------------|--------------------------------|
| `DENO_VERSION`       | Deno runtime version           |
| `TINI_VERSION`       | tini (init) version            |
| `COPILOT_CLI_VERSION`| GitHub Copilot CLI npm package version  |

## Build & Run Commands

The `Makefile` provides the following targets:

| Target    | Description                                |
|-----------|--------------------------------------------|
| `build`   | Build the container image                  |
| `up`      | Start the container (detached)             |
| `down`    | Stop the container                         |
| `restart` | Stop and start the container               |
| `logs`    | Tail container logs                        |
| `shell`   | Open a bash shell in the running container |
| `clean`   | Stop container and remove the image        |
| `prune`   | Remove all unused containers/networks/images |
| `rebuild` | Clean then build from scratch              |

Default runtime is Docker. Set `CONTAINER_RUNTIME=podman` to use Podman:

```
make build CONTAINER_RUNTIME=podman
```

## Container Details

- **Base image:** AlmaLinux 9.4
- **Init system:** tini
- **Working directory:** `/workspace/` (host repo mounted via volume)
- **Timezone:** Asia/Tokyo
- **Installed tools:** Deno, GitHub Copilot CLI
- **GitHub Copilot CLI install method:** `curl -fsSL https://gh.io/copilot-install | VERSION=<version> bash`

## Development Notes

- The container mounts the host repository at `/workspace/` — changes inside the container are reflected on the host.
- After changing any version or Containerfile content, run `make rebuild` (or `make clean build up`) to apply changes.
- Keep `README.md` and `README_ja.md` up to date when user-facing behavior or documented usage changes. Do not add version-specific documentation when the existing version-neutral guidance remains accurate.

## Git Commit Conventions

- Group related changes into commits at an appropriate granularity.
- Use a concise commit message with an emoji that clearly states the intent or reason for the change, rather than merely listing the files or implementation details.
- When creating commits through pi, include these trailers using the current model name and pi-coding-agent version:

  ```text
  Co-Authored-By: ${Model Name} <noreply@pi.dev>
  Generated-By: pi ${version of pi-coding-agent}
  ```
