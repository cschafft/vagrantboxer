source "vmware-iso" "goldenimage" {
  iso_url             = local.iso_url
  iso_checksum        = local.iso_checksum
  cleanup_remote_cache = false

  vm_name             = local.name
  vmdk_name           = local.name
  version             = local.vm_hw_version

  guest_os_type       = "ubuntu-64"
  cpus                = 2
  memory              = local.vm_memory
  disk_size           = local.vm_disk_size
  disk_adapter_type   = "scsi"
  disk_type_id        = "1"
  network             = "nat"
  sound               = false
  usb                 = false
  headless            = true
    

  shutdown_command    = "echo '${local.password}' | sudo -S systemctl poweroff"

  http_directory      = "http"
  boot_command        = [
    "e<wait><down><down><down><end> ipv6.disable=1 autoinstall 'ds=nocloud;s=http://{{ .HTTPIP }}:{{ .HTTPPort }}/'<F10>"
  ]

  boot_wait           = "10s"

  communicator        = "ssh"
  ssh_username        = local.username
  ssh_password        = local.password
  ssh_timeout         = "60m"
  ssh_host            = "192.168.192.10"

  output_directory    = "template"
  format              = "vmx"
  skip_compaction     = false
  vmx_data = {
    "ethernet0.connectionType" = "nat"
    "ethernet0.addressType"    = "generated"
  }
}
