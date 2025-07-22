build {
  sources = ["source.vmware-iso.goldenimage"]

  provisioner "shell" {
    inline = [
      "echo '${local.password}' | sudo -S bash -c \"echo 'lab ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/lab-temp\"",
      "echo '${local.password}' | sudo -S chmod 440 /etc/sudoers.d/lab-temp"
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
  
  provisioner "file" {
    source      = "http/base-prototype.dconf"
    destination = "/tmp/base-prototype.dconf"
  }
  
  
  
  
  provisioner "shell" {
    script = "scripts/customize.sh"
  }

  provisioner "shell" {
    inline = [
      "sudo rm -f /etc/sudoers.d/lab-temp"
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
