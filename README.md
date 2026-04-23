# test-it-locally Monorepo

This repository provides a unified, maintainable workflow for building, customizing, and testing GitHub Actions runner images on Proxmox infrastructure. It is designed to streamline the process of provisioning base images, porting upstream runner-images, and applying post-provisioning steps for Garm integration.

---

## Project Structure

```
base/           # Packer/Ansible for Windows & Ubuntu base images (templates, scripts)
runner-images/  # Upstream runner-images port (managed as a git subtree)
garm-post/      # Garm post-provisioning scripts/tools
docs/           # Documentation, architecture, update guides
```

---

## Components

### 1. **Base Image Provisioning (`base/`)**
- **Purpose:** Build Windows base images using Packer/Ansible and import Ubuntu cloud-init enabled images into Proxmox as templates.
- **Contents:** Packer templates, Ansible playbooks, helper scripts.

### 2. **Runner Images Port (`runner-images/`)**
- **Purpose:** Port of [actions/runner-images](https://github.com/actions/runner-images) adapted for Proxmox.
- **Upstream Sync:** Managed as a `git subtree` for easy updates.
- **Customization:** Proxmox-specific changes are documented and isolated.

### 3. **Garm Post-Provisioning (`garm-post/`)**
- **Purpose:** Scripts and tools to re-provision runner images after import, including:
  - Installing/configuring the Garm agent
  - Adding cached Gitea Act runner binaries
  - Applying additional bootstrap logic

### 4. **Documentation (`docs/`)**
- **Purpose:** Architecture, update guides, provisioning instructions, and development notes.

---

## Upstream Sync Workflow

The `runner-images/` directory is managed as a git subtree. To update from upstream:

```sh
git subtree pull --prefix=runner-images https://github.com/actions/runner-images.git main --squash
```

Resolve conflicts, test, and document any required changes.

---

## Next Steps

1. **Populate `base/`** with your Packer/Ansible templates and scripts for Windows and Ubuntu images.
2. **Add the runner-images subtree:**
   ```sh
   git subtree add --prefix=runner-images https://github.com/actions/runner-images.git main --squash
   ```
3. **Document and implement Proxmox-specific changes** in `runner-images/`.
4. **Develop post-provisioning scripts** in `garm-post/` for Garm and runner integration.
5. **Expand documentation** in `docs/` as the project evolves.
6. **Automate subtree updates** using a `justfile` recipe (see below).

---

## Example `justfile` Recipe

Add this to your `justfile` for easy subtree updates:

```
update-runner-images:
    git subtree pull --prefix=runner-images https://github.com/actions/runner-images.git main --squash
```

---

## Contributing & Commit Hygiene

- Use feature branches for each logical change.
- Squash commits before merging to main.
- Use clear, conventional commit messages.
- Document all Proxmox-specific changes and update processes.

---

## License

See individual directories for license information. Upstream code in `runner-images/` retains its original license.

---

> For questions, improvements, or to get involved, see the `docs/` directory or open an issue.