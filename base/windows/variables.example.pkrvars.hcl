# Example Packer variable values for Windows base image (test-it-locally/base/windows)
# - Copy this file to `variables.pkrvars.hcl` (or pass via CLI / environment) and
#   fill sensitive values (proxmox_password, ssh_password, install_password) before use.
# - Do NOT commit filled-in secrets to git.

proxmox_url                  = "https://proxmox.example.com:8006/api2/json"
insecure_skip_tls_verify     = false
proxmox_user                 = "root@pam"
proxmox_password             = ""     # <-- supply via local file or environment (sensitive)

node                        = "pve"
vm_template_name            = "packer-windows-template"
cores                       = 4
memory                      = 8192
vm_os                       = "win11"
vm_bios                     = "ovmf"

os_disk_size                = "32G"
disk_storage_pool           = "local-lvm"

iso_storage_pool            = "san-repo"
iso_file                    = "san-repo:iso/en-us_windows_server_2022_eval_x64fre.iso"
virtio_win_iso_file         = "san-repo:iso/virtio-win.iso"

unattended_iso_storage_pool = "local"
unattended_os               = "ws2022"

boot_wait                   = "30s"
boot_command                = ["<enter><enter>", "\\efi\\boot\\bootx64.efi<enter><wait>", "<enter>"]

network_bridge              = "vmbr0"

efi_storage_pool            = "local"
efi_type                    = "4m"
efi_pre_enrolled_keys       = true

ssh_username                = "Administrator"
ssh_password                = ""     # <-- supply via local file or environment (sensitive)
ssh_timeout                 = "1h"

cdrom_drive                 = "D:"
virtio_cdrom_drive          = "E:"
timezone                    = "UTC"

# Optional overrides
disk_size_gb                = ""     # e.g. "64G" to override defaults from locals, leave empty to use defaults

# Compatibility / helper values (kept for parity with some upstream templates)
install_user                = "Administrator"
install_password            = ""     # <-- supply via local file or environment (sensitive)
