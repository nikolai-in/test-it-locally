locals {
  # Minimal locals for base-only Windows images.
  # This file intentionally includes only base image entries (win22, win25)
  # and omits runner-specific fields (runner_template, runner_vm_id, etc.).
  #
  # The build should set `var.image_os` to one of the keys below ("win22" | "win25")
  # so `local.image_properties` resolves to the chosen image's properties.

  driver_names = [
    "Balloon",
    "NetKVM",
    "vioscsi",
    "viostor",
  ]

  # Map image key -> driver folder version (used when composing driver paths)
  windows_driver_versions = {
    "win22" = "2k22"
    "win25" = "2k25"
  }

  image_properties_map = {
    "win22" = {
      # ISO filename present in your proxmox ISO storage (adjust as needed)
      windows_iso   = "en-us_windows_server_2022_eval_x64fre.iso"
      # Image index within the ISO (used by autounattend to pick the correct image)
      image_index   = "4"
      # Target disk size for the base image (fall back to 32G if var not set)
      disk_size     = coalesce(var.disk_size_gb, "32G")
      # Template name to use for the resulting base template in Proxmox
      base_template = "windows-2022-base"
      # Optional license key (leave empty here; populate externally if required)
      license_key   = ""
      # Driver paths injected into autounattend (virtio driver layout)
      driver_paths  = [
        for driver in local.driver_names : "${driver}\\${local.windows_driver_versions["win22"]}\\amd64"
      ]
    },

    "win25" = {
      windows_iso   = "en-us_windows_server_2025_eval_x64fre.iso"
      image_index   = "4"
      disk_size     = coalesce(var.disk_size_gb, "32G")
      base_template = "windows-2025-base"
      license_key   = ""
      driver_paths  = [
        for driver in local.driver_names : "${driver}\\${local.windows_driver_versions["win25"]}\\amd64"
      ]
    }
  }

  # Convenience accessor: pick properties for the active image_os (must be provided via var.image_os)
  image_properties = local.image_properties_map[var.image_os]
}
