// Constantes
locals {
  iso_url        = "https://old-releases.ubuntu.com/releases/24.04.2/ubuntu-24.04.2-live-server-arm64.iso"
  iso_checksum   = "sha256:9fd122eedff09dc57d66e1c29acb8d7a207e2a877e762bdf30d2c913f95f03a4"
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
