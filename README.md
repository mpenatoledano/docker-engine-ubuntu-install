# Docker Engine Ubuntu Installation Scripts

A collection of bash scripts to automate the installation and configuration of Docker Engine on Ubuntu systems.

## Overview

This project provides a streamlined approach to installing Docker Engine on Ubuntu by automating the official installation process and post-installation setup steps. It includes utilities for managing the Docker daemon startup behavior.

## Prerequisites

- Ubuntu LTS (20.04, 22.04, or later)
- Sudo access on the system
- Internet connection

## Quick Start

### Step 1: Install Docker Engine
```bash
./1-docker-install.sh
```
This script:
- Updates package indexes
- Installs required dependencies (ca-certificates, curl)
- Sets up Docker's official GPG key
- Adds Docker's repository to APT sources
- Installs Docker Engine, CLI tools, and plugins
- Verifies the Docker service is running

### Step 2: Configure Non-Root User Access
```bash
./2-post-install.sh
```
This script:
- Creates a Docker group
- Adds the current user to the Docker group
- Applies group membership changes
- Verifies Docker installation by running `hello-world` container

## Scripts Reference

| Script | Purpose |
|--------|---------|
| `1-docker-install.sh` | Main Docker Engine installation and setup |
| `2-post-install.sh` | Configure user permissions to run Docker without sudo |
| `enable-docker-service.sh` | Enable Docker daemon to start automatically on boot |
| `disable-docker-service.sh` | Disable Docker daemon from starting on boot |

## Service Management

### Enable Docker to Start on Boot
```bash
./enable-docker-service.sh
```

### Disable Docker Auto-Start on Boot
```bash
./disable-docker-service.sh
```

## Important Notes

- All scripts require sudo privileges
- After running Step 2, you may need to log out and back in (or use `newgrp docker`) for group membership changes to take effect
- The installation follows the official Docker documentation for Ubuntu

## References

- [Docker Engine Installation on Ubuntu](https://docs.docker.com/engine/install/ubuntu/)
- [Docker Post-Installation Steps](https://docs.docker.com/engine/install/linux-postinstall/)

## License

These scripts are provided as-is for educational and automation purposes.
