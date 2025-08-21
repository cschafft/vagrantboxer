// Constantes
locals {
  iso_url        = "https://releases.ubuntu.com/24.04.3/ubuntu-24.04.3-live-server-amd64.iso"
  iso_checksum   = "sha256:c3514bf0056180d09376462a7a1b4f213c1d6e8ea67fae5c25099c6fd3d8274b"
  vm_memory      = 4096
  vm_disk_size   = 20480
  name           = "vm-ubuntuserver24_04"
  headless       = false
  username       = "lab"
  password       = ".etml-"
  vm_hw_version  = "21" // VMware Workstation 17 / ESXi 8.x
  box_name       = "pkr_ubuntu_2404"
  box_file       = "${local.name}.box"
  
}

packer {
  required_version = ">= 1.7.0"
  required_plugins {
    vmware = {
      version = ">= 1.0.0"
      source  = "github.com/hashicorp/vmware"
    }
    
    vagrant = {
      version = ">= 1.0.4"
      source  = "github.com/hashicorp/vagrant"
    }
  }
}
