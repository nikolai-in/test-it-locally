build {
  name = "windows-base"

  sources = [
    "source.proxmox-iso.windows_base"
  ]

  // Early restart hook: gives the VM a stable state before we attempt provisioners.
  provisioner "windows-restart" {
  }

  // Optional: run Windows Update cycles using a plugin if you add required_plugins.
  // If you want the rgl/windows-update plugin, add it to the top-level packer block
  // in your `source.pkr.hcl` and add a `provisioner "windows-update"` stanza here.
  //
  // Example (uncomment if using windows-update plugin):
  // provisioner "windows-update" {
  //   search_criteria = "IsInstalled=0"
  //   filters = [
  //     "exclude:$_.Title -match 'Preview'",
  //     "exclude:$_.Title -match 'Beta'",
  //     "exclude:$_.Title -match 'Windows Recovery Environment'",
  //     "exclude:$_.InstallationBehavior.CanRequestUserInput",
  //     "include:$true",
  //   ]
  // }

  // After updates and reboots, run base image optimization steps:
  provisioner "powershell" {
    // This script should:
    // - disable hibernation
    // - clean Windows Update cache
    // - run DISM component cleanup /ResetBase where appropriate
    // - clear temporary files and event logs
    // - zero free space to make thin-provisioned storage reclaim blocks
    script  = "${path.root}/../scripts/build/Optimize-BaseImage.ps1"
    timeout = "45m"
  }

  // Ensure a restart after operations that require it (DISM /ResetBase etc).
  provisioner "windows-restart" {
    restart_timeout = "10m"
  }

  // Install Cloudbase-Init using a PowerShell module or script.
  // We copy the module files to the guest and then invoke the installer.
  provisioner "file" {
    // Source directory (relative to this template's root) containing
    // a PowerShell module or installer for Cloudbase-Init.
    //
    // If you prefer the module approach used in cloudbase-init-packer-scripts,
    // place the `CloudbaseInitSetup` module under `../PSModules/CloudbaseInitSetup`.
    source      = "${path.root}/../PSModules/CloudbaseInitSetup"
    // Destination must be quoted on Windows paths when Packer passes it through.
    destination = "\"C:\\Program Files\\WindowsPowerShell\\Modules\\CloudbaseInitSetup\""
  }

  provisioner "powershell" {
    script = "${path.root}/../scripts/build/Install-CloudBase.ps1"
  }

  // Copy Cloudbase-Init configuration files
  provisioner "file" {
    source      = "${path.root}/../assets/base/config/"
    // Cloudbase-Init expects its config under Program Files\Cloudbase Solutions\Cloudbase-Init\conf
    destination = "\"C:/Program Files/Cloudbase Solutions/Cloudbase-Init/conf\""
  }

  // Set service startup and stop it so the template is saved in a clean state.
  provisioner "powershell" {
    inline = [
      "Set-Service cloudbase-init -StartupType Manual",
      "Stop-Service cloudbase-init -Force -Confirm:$false"
    ]
  }

  // Final cleanup: clear any Packer temp files if needed (this can be left to Optimize script).
  provisioner "powershell" {
    inline = [
      "$ErrorActionPreference = 'Continue'",
      "Write-Output 'Base image build complete. Performing final cleanup.'"
    ]
  }
}
