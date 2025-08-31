packer {
  required_version = ">= 1.10.0"

  required_plugins {
    vmware = {
      source  = "github.com/hashicorp/vmware"
      version = ">= 1.1.2"
    }
    virtualbox = {
      source  = "github.com/hashicorp/virtualbox"
      version = ">= 1.0.0"
    }
  }
}

# --------------------
# Variables
# --------------------
variable "boot_wait"      {
   type = string
   default = "5s" 
}
variable "disk_size"      { 
  type = string
  default = "40960" 
} 
variable "iso_checksum"   {
  type = string
  default = "D0EF4502E350E3C6C53C15B1B3020D38A5DED011BF04998E950720AC8579B23D"
}
variable "iso_url"        { 
  type = string
  default = "https://software-static.download.prss.microsoft.com/dbazure/888969d5-f34g-4e03-ac9d-1f9786c66749/26100.1742.240906-0331.ge_release_svc_refresh_SERVER_EVAL_x64FRE_en-us.iso" 
}
variable "memsize"        {
  type = string
  default = "2048"
}
variable "numvcpus"       { 
  type = string
  default = "2" 
}
variable "vm_name"        { 
  type = string
  default = "Win2025" 
}
variable "winrm_username" { 
  type = string
  default = "Administrator" 
}
variable "winrm_password" { 
  type = string
  default = "packer" 
}

# --------------------
# Sources (builders)
# --------------------
source "vmware-iso" "win2025" {
  guest_os_type   = "windows9srv-64"
  vm_name         = var.vm_name

  boot_wait       = var.boot_wait
  disk_size       = var.disk_size
  disk_type_id    = "0"
  headless        = false

  iso_url         = var.iso_url
  iso_checksum    = var.iso_checksum

  communicator    = "winrm"
  winrm_username  = var.winrm_username
  winrm_password  = var.winrm_password
  winrm_port      = 5986
  winrm_use_ssl   = true
  winrm_insecure  = true
  winrm_timeout   = "4h"

  floppy_files    = ["scripts/Autounattend.xml"]

  shutdown_command = "shutdown /s /t 5 /f /d p:4:1 /c \"Packer Shutdown\""
  shutdown_timeout = "30m"
  skip_compaction  = false

  vmx_data = {
    "memsize"            = var.memsize
    "numvcpus"           = var.numvcpus
    "virtualHW.version"  = "14"
    "scsi0.virtualDev"   = "lsisas1068"
  }
}

# --------------------
# Build + Provisioners
# --------------------
build {
  name    = "win2019-multi"
  sources = [
    "source.vmware-iso.win2025"
  ]

  # Provisioners spécifiques VMware
  provisioner "powershell" {
    only    = ["source.vmware-iso.win2025"]
    scripts = ["scripts/vmware-tools.ps1"]
    pause_before = "1m"
  }

  # Provisioners communs
  provisioner "powershell" {
    scripts = ["scripts/setup.ps1"]
  }

  provisioner "windows-restart" {
    restart_timeout = "30m"
  }

  provisioner "powershell" {
    scripts = ["scripts/win-update.ps1"]
  }

  provisioner "windows-restart" {
    restart_timeout = "30m"
  }

  provisioner "powershell" {
    scripts = ["scripts/win-update.ps1"]
  }

  provisioner "windows-restart" {
    restart_timeout = "30m"
  }

  provisioner "powershell" {
    scripts       = ["scripts/cleanup.ps1"]
    pause_before  = "1m"
  }

  post-processor "vagrant" {
    output = "winsrv2025.box"
  }
  

}
