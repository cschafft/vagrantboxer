build {
  sources = ["source.vmware-iso.goldenimage"]

  provisioner "shell" {
    inline = [
      "echo '${local.password}' | sudo -S bash -c \"echo 'packer ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/packer-temp\"",
      "echo '${local.password}' | sudo -S chmod 440 /etc/sudoers.d/packer-temp"
    ]
  }

  provisioner "shell" {
    inline = [
      "sudo mkdir -p /usr/share/backgrounds/custom"
    ]
  }

  provisioner "file" {
    source      = "http/wallpaper.png"
    destination = "/tmp/wallpaper.png"
  }

  provisioner "shell" {
    script = "scripts/setup.sh"
    expect_disconnect = true
  }

  provisioner "shell" {
    script = "scripts/customize.sh"
  }


  provisioner "shell" {
    inline = [
      "sudo rm -f /etc/sudoers.d/packer-temp"
    ]
  }

  post-processor "vagrant" {
    output = "${local.name}.box"
  }
  
  post-processor "shell-local" {
  inline = [
    "echo ''",
    "echo 'Box créée avec succès !'",
    "echo 'Pour l’ajouter à Vagrant :'",
    "echo 'vagrant box add ${local.box_name} ${local.box_file} --provider=vmware_desktop --force'",
    "echo ''"
  ]
}
}
