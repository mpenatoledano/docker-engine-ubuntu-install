# Docker Engine Ubuntu Installation Assistant Instructions

## Project Overview

This repository contains modular bash scripts for installing and managing Docker Engine on Ubuntu systems. Scripts follow Docker's official installation documentation with post-installation configuration for non-root access.

## Architecture & Script Organization

**Installation Workflow (Sequential Execution)**
- `1-docker-install.sh`: APT repository setup and Docker package installation (~23 lines)
- `2-post-install.sh`: User group configuration and verification (~6 lines)
- Services management scripts: Toggle Docker service autostart

Each script is idempotent-friendly but expect operator validation between steps due to sudo prompts and system state changes.

## Key Patterns & Conventions

### Bash Script Standards
- Use `#!/bin/bash` shebang (not `/bin/sh`) - required for bash-specific syntax
- Reference original Docker documentation via inline comments with links (`# https://docs.docker.com/engine/...`)
- Prefix system commands with `sudo` where required; include inline comments explaining privileges
- Source system environment variables with `source` (e.g., `$(. /etc/os-release && echo...)`) for Ubuntu version detection
- Commented code for optional steps uses `#` prefix (e.g., `#sudo systemctl start docker`) to preserve intent

### Critical Implementation Details
- **GPG Key Management**: Keys stored in `/etc/apt/keyrings/` with explicit permissions (`chmod a+r`)
- **APT Sources Format**: Use `/etc/apt/sources.list.d/docker.sources` file format (not deprecated `sources.list` entries)
- **Dynamic Ubuntu Detection**: Extract `UBUNTU_CODENAME` or `VERSION_CODENAME` from `/etc/os-release` for repository suite matching
- **Service Management**: Use `systemd` commands (`systemctl`) for both `docker.service` and `containerd.service`
- **Post-Install Group Setup**: Create docker group and add current user; `newgrp` command refreshes group membership in session
- **Verification**: Include `docker run hello-world` as final validation step

### Complementary Script Pairs
- `enable-docker-service.sh` and `disable-docker-service.sh` contain opposite systemctl enable/disable commands
- Commented original state in each to show intended configuration
- Both manage docker.service AND containerd.service together for consistency

## Common Development Workflow

1. **Testing**: Run scripts sequentially in clean Ubuntu container/VM, verify with `systemctl status docker` and docker commands
2. **Documentation Updates**: Keep inline comments aligned with Docker official documentation versions
3. **Modifications**: When updating scripts:
   - Maintain comment explanations for privileged operations
   - Verify Ubuntu version detection works across LTS versions (20.04, 22.04, 24.04)
   - Test service enable/disable idempotence
   - Confirm no hardcoded paths except standard system directories

## Critical Considerations

- **Sudo Availability**: All scripts assume passwordless sudo or user runs with `-S` flag
- **System State**: Scripts detect current Ubuntu version; test across multiple LTS distributions
- **Docker Daemon Socket**: Post-install assumes user will execute docker commands without sudo (docker group membership)
- **Service Conflicts**: Verify installation doesn't conflict with existing Docker installations or old package repositories
- **Documentation Drift**: Update inline comment URLs if Docker official docs change

## When Enhancing This Project

- Add validation checks before destructive operations (e.g., check repo already added before adding)
- Preserve scripting simplicity - avoid complex functions that reduce transparency
- Include error handling with informative messages (use `set -e` and error traps if adding complexity)
- Test new features on fresh Ubuntu systems matching documented support
