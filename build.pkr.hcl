build {
  sources = ["source.vmware-iso.goldenimage"]

  provisioner "shell" {
    inline = [
      "echo '${local.password}' | sudo -S bash -c \"echo 'packer ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/packer-temp\"",
      "echo '${local.password}' | sudo -S chmod 440 /etc/sudoers.d/packer-temp"
    ]
  }


  

  provisioner "file" {
    source      = "http/wallpaper.png"
    destination = "/tmp/wallpaper.png"
  }
  
  provisioner "file" {
    source      = "http/.zshrc"
    destination = "/tmp/.zshrc"
  }
  
  provisioner "file" {
    source      = "http/starship.toml"
    destination = "/tmp/starship.toml"
  }
  


  provisioner "file" {
    source      = "http/fonts"
    destination = "/tmp/fonts"
  }
  
  provisioner "shell" {
    inline = [
      "sudo mkdir -p /usr/share/fonts/truetype/FiraCode",
      "sudo cp /tmp/fonts/*.ttf /usr/share/fonts/truetype/FiraCode/",
      "sudo apt install -y fontconfig",
      "sudo fc-cache -fv"
    ]
  }
  
  provisioner "shell" {
    script = "scripts/install_zsh.sh"
  }

  provisioner "shell" {
    script = "scripts/setup.sh"
    expect_disconnect = true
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
