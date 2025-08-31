// Constantes
locals {
<<<<<<< HEAD
  iso_url        = "https://old-releases.ubuntu.com/releases/24.04.2/ubuntu-24.04.2-live-server-arm64.iso"
  iso_checksum   = "sha256:9fd122eedff09dc57d66e1c29acb8d7a207e2a877e762bdf30d2c913f95f03a4"
=======
  iso_url        = "https://releases.ubuntu.com/24.04.3/ubuntu-24.04.3-live-server-amd64.iso"
  iso_checksum   = "sha256:c3514bf0056180d09376462a7a1b4f213c1d6e8ea67fae5c25099c6fd3d8274b"
>>>>>>> a88406af242398a2abbe052ed1d7e772e4f481bb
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
