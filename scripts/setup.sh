#!/bin/bash
set -euxo pipefail

echo "[INFO] Mise à jour des dépôts"
sudo apt-get update -y
sudo apt-get upgrade -y

echo "[INFO] Installation des paquets desktop et outils VMware"
sudo apt-get install -y \
    ubuntu-desktop-minimal \
    open-vm-tools \
    open-vm-tools-desktop \
    dconf-cli \
    dbus-x11 \
    network-manager




echo "[INFO] Ajout de l'utilisateur Vagrant"
sudo useradd -m -s /bin/bash vagrant
echo "vagrant:vagrant" | sudo chpasswd
echo "vagrant ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/vagrant
sudo mkdir -p /home/vagrant/.ssh
sudo curl -fsSL https://raw.githubusercontent.com/hashicorp/vagrant/master/keys/vagrant.pub -o /home/vagrant/.ssh/authorized_keys
sudo chown -R vagrant:vagrant /home/vagrant/.ssh
sudo chmod 700 /home/vagrant/.ssh
sudo chmod 600 /home/vagrant/.ssh/authorized_keys

sudo mv /tmp/wallpaper.png /usr/share/backgrounds/custom/wallpaper.png
sudo -u packer DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/1000/bus" \
  gsettings set org.gnome.desktop.background picture-uri "file:///usr/share/backgrounds/custom/wallpaper.png"



echo "[INFO] Activation de NetworkManager"
sudo systemctl enable NetworkManager
sudo systemctl start NetworkManager

echo "[INFO] Planification d’un redémarrage dans 20 secondes"
#{ sleep 20; sudo reboot; } & 


echo "[INFO] Écriture propre du fichier Netplan pour NetworkManager"
sudo bash -c 'cat > /etc/netplan/01-netcfg.yaml <<EOF
network:
  version: 2
  renderer: NetworkManager
  ethernets:
    ens160:
      dhcp4: false
      addresses:
        - 192.168.192.10/24
      gateway4: 192.168.192.2
      nameservers:
        addresses: [192.168.192.2]
EOF'

sudo chmod 600 /etc/netplan/01-netcfg.yaml

echo "[INFO] Application de la configuration réseau"
sudo netplan generate
sudo netplan apply

echo "[INFO] Désactivation de systemd-networkd"
sudo systemctl disable systemd-networkd || true
sudo systemctl stop systemd-networkd || true
sudo systemctl mask systemd-networkd || true

sudo bash -c 'rm -f /etc/netplan/*.yaml'


echo "[INFO] Setup terminé avec succès"

