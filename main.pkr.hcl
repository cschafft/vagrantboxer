// Constantes
locals {
  iso_url        = "https://releases.ubuntu.com/24.04/ubuntu-24.04.2-live-server-amd64.iso"
  iso_checksum   = "sha256:d6dab0c3a657988501b4bd76f1297c053df710e06e0c3aece60dead24f270b4d"
  vm_memory      = 4096
  vm_disk_size   = 20480
  name           = "vm-ubuntuserver24_04"
  headless       = false
  username       = "packer"
  password       = "MotDePasse"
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
