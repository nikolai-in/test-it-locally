# Garm Post-Provisioning

This directory contains scripts and tools for post-provisioning runner images with Garm and related components.

## Purpose

After the base runner image is built and imported into Proxmox, these post-provisioning steps are used to:

- Install and configure the Garm agent
- Add or update cached Gitea Act runner binaries
- Apply any additional configuration or bootstrap logic required for integration with Garm or your CI/CD environment

## Structure

- `scripts/` — Shell, PowerShell, or Ansible scripts for post-provisioning tasks
- `templates/` — Cloud-init or configuration templates
- `README.md` — This file

## Usage

See the top-level project README for how and when to invoke these post-provisioning steps as part of your image lifecycle.

---

> Expand this documentation as you add scripts and automation to this directory.