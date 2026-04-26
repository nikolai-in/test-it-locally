// Packer variables for Windows base image (Proxmox + SSH-based flow).
// Populate sensitive values either via a `.pkrvars.hcl` file (not committed) or
// environment variables when running packer.

variable "proxmox_url" {
  description = "Proxmox API URL"
  type        = string
  default     = "https://proxmox.example.com:8006/api2/json"
}

variable "image_os" {
  description = "Target image_os key to select image properties (win22 | win25)"
  type        = string
  default     = "win22"
}

variable "insecure_skip_tls_verify" {
  description = "Skip TLS verification for Proxmox (use only in lab)"
  type        = bool
  default     = false
}

variable "proxmox_user" {
  description = "Proxmox username"
  type        = string
  default     = "root@pam"
}

variable "proxmox_password" {
  description = "Proxmox password (leave empty and supply via pkrvars / env)"
  type        = string
  default     = ""
  sensitive   = true
}

variable "node" {
  description = "Proxmox node name to create VMs on"
  type        = string
  default     = "pve"
}

variable "vm_template_name" {
  description = "Name to use for the temporary VM / template created by packer"
  type        = string
  default     = "packer-windows-template"
}

variable "cores" {
  description = "CPU cores for the VM"
  type        = number
  default     = 4
}

variable "memory" {
  description = "VM memory in MB"
  type        = number
  default     = 8192
}

variable "vm_os" {
  description = "Value for the VM 'os' field (e.g. win11)"
  type        = string
  default     = "win11"
}

variable "vm_bios" {
  description = "BIOS type for the VM (ovmf for UEFI)"
  type        = string
  default     = "ovmf"
}

variable "os_disk_size" {
  description = "OS disk size (Packer/Proxmox accepts e.g. '32G')"
  type        = string
  default     = "32G"
}

variable "disk_storage_pool" {
  description = "Storage pool for VM disks"
  type        = string
  default     = "local-lvm"
}

variable "iso_storage_pool" {
  description = "Storage pool where ISOs live"
  type        = string
  default     = "san-repo"
}

variable "iso_file" {
  description = "Full Proxmox storage:iso path to the Windows ISO"
  type        = string
  default     = "san-repo:iso/windows_server_2022_EVAL_x64.iso"
}

variable "virtio_win_iso_file" {
  description = "Proxmox storage:iso path to the virtio-win ISO"
  type        = string
  default     = "san-repo:iso/virtio-win.iso"
}

variable "unattended_iso_storage_pool" {
  description = "Storage pool used to create the small unattended CD ISO"
  type        = string
  default     = "local"
}

variable "unattended_os" {
  description = "Unattended directory name containing the rendered autounattend.xml"
  type        = string
  default     = "ws2022"
}

variable "boot_wait" {
  description = "Time to wait before issuing boot/EFI commands"
  type        = string
  default     = "30s"
}

variable "boot_command" {
  description = "Boot command sequence to start the installer (array supported by Packer source)"
  type        = any
  default     = ["<enter><enter>", "\\efi\\boot\\bootx64.efi<enter><wait>", "<enter>"]
}

variable "network_bridge" {
  description = "Proxmox network bridge to attach to"
  type        = string
  default     = "vmbr0"
}

variable "efi_storage_pool" {
  description = "Storage pool to use for EFI-related artifacts"
  type        = string
  default     = "local"
}

variable "efi_type" {
  description = "EFI storage size/type (as accepted by your proxmox plugin)"
  type        = string
  default     = "4m"
}

variable "efi_pre_enrolled_keys" {
  description = "Whether to pre-enroll Secure Boot keys (true to enable)"
  type        = bool
  default     = true
}

variable "ssh_username" {
  description = "SSH user Packer will use after OpenSSH is installed on the guest"
  type        = string
  default     = "Administrator"
}

variable "ssh_password" {
  description = "SSH password for the above user (supply via .pkrvars or env)"
  type        = string
  default     = ""
  sensitive   = true
}

variable "ssh_timeout" {
  description = "Timeout for SSH communicator"
  type        = string
  default     = "1h"
}

variable "cdrom_drive" {
  description = "Drive letter where the unattended CD is mounted inside the guest (used in autounattend)"
  type        = string
  default     = "D:"
}

variable "virtio_cdrom_drive" {
  description = "Drive letter where the virtio-win ISO will be mounted (used by autounattend to find drivers)"
  type        = string
  default     = "E:"
}

variable "timezone" {
  description = "Timezone to set in the autounattend template"
  type        = string
  default     = "UTC"
}

variable "disk_size_gb" {
  description = "Optional override for disk size used by locals (e.g. '64G'). If empty the default is used."
  type        = string
  default     = ""
}

variable "install_user" {
  description = "Username used by some upstream templates when WinRM is used (kept for compatibility)"
  type        = string
  default     = "Administrator"
}

variable "install_password" {
  description = "Password for install_user (kept for compatibility; do not commit)"
  type        = string
  default     = ""
  sensitive   = true
}
