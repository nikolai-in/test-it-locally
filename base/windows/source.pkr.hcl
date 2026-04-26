packer {
  required_plugins {
    proxmox = {
      version = ">= 1.1.6"
      source  = "github.com/hashicorp/proxmox"
    }
  }
}

source "proxmox-iso" "windows_base" {
  # Proxmox connection
  proxmox_url              = var.proxmox_url
  insecure_skip_tls_verify = var.insecure_skip_tls_verify
  username                 = var.proxmox_user
  password                 = var.proxmox_password
  node                     = var.node

  # VM template / machine configuration
  vm_name         = var.vm_template_name
  cores           = var.cores
  memory          = var.memory
  os              = var.vm_os
  bios            = var.vm_bios
  scsi_controller = "virtio-scsi-pci"
  qemu_agent      = true

  # Disks
  disks {
    disk_size    = var.os_disk_size
    storage_pool = var.disk_storage_pool
    type         = "virtio"
  }

  # EFI config (optional, controlled by variables)
  efi_config {
    efi_storage_pool  = var.efi_storage_pool
    efi_type          = var.efi_type
    pre_enrolled_keys = var.efi_pre_enrolled_keys
  }

  # Boot / ISO configuration
  iso_file     = var.iso_file
  unmount_iso  = true
  boot_wait    = var.boot_wait
  boot_command = var.boot_command

  # Add a small unattended CD with rendered autounattend.xml and helper scripts (OpenSSH, virtio).
  # Use `cd_content` with `templatefile()` so Packer renders the template into the ISO.
  additional_iso_files {
    iso_storage_pool = var.unattended_iso_storage_pool
    unmount          = true
    cd_content = {
      # Render autounattend from the pkrtpl template in this directory.
      # The template expects variables such as `user`, `password`, `cdrom_drive`,
      # `license_key`, `timezone`, `index`, `virtio_cdrom_drive`, and `driver_paths`.
      "autounattend.xml" = templatefile("${path.root}/unattend.pkrtpl", {
        user               = var.ssh_username,
        password           = var.ssh_password,
        cdrom_drive        = var.cdrom_drive,
        license_key        = local.image_properties.license_key,
        timezone           = var.timezone,
        index              = local.image_properties.image_index,
        virtio_cdrom_drive = var.virtio_cdrom_drive,
        driver_paths       = local.image_properties.driver_paths
      })

      # Include helper scripts directly by embedding their file contents into the CD.
      # The unpacked filenames will be the keys used here, referenced by the autounattend template.
      "install-openssh-server.ps1"     = file("${path.root}/scripts/install-openssh-server.ps1")
      "install-virtio-guest-tools.ps1" = file("${path.root}/scripts/install-virtio-guest-tools.ps1")
    }
    # leave other defaults; this CD will be attached and available during first boot
    type = "sata"
    index = 0
  }

  # Attach virtio-win ISO as a second CD (if specified)
  additional_iso_files {
    iso_file = var.virtio_win_iso_file
    iso_storage_pool = var.iso_storage_pool
    unmount = true
    type = "sata"
    index = 1
  }

  # Network
  network_adapters {
    bridge = var.network_bridge
    model  = "virtio"
  }

  # Use SSH communicator: first-boot installs OpenSSH and then Packer will
  # use SSH for further provisioning steps.
  communicator = "ssh"
  ssh_username = var.ssh_username
  ssh_password = var.ssh_password
  ssh_timeout  = var.ssh_timeout
}
