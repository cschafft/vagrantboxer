#!/bin/bash
set -euxo pipefail

echo "[INFO] Installation des paquets desktop et outils VMware"
sudo apt install -y --no-install-recommends \
   ubuntu-desktop-minimal \
   dbus-x11 \
   network-manager \
   open-vm-tools \
   open-vm-tools-desktop
#sudo apt install -y --no-install-recommends \
#  gnome-shell \
#  gnome-session \
#  gdm3 \
#  gnome-terminal \
#  gnome-control-center \
#  gnome-settings-daemon \
#  mutter \
#  nautilus \
#  adwaita-icon-theme \
#  gnome-backgrounds \
#  network-manager \
#  dbus-x11 \
#  xdg-user-dirs \
#  gnome-tweaks \
#  open-vm-tools \
#  open-vm-tools-desktop

echo "[INFO] Ajout de l'utilisateur Vagrant"
sudo useradd -m -s /bin/bash vagrant
echo "vagrant:vagrant" | sudo chpasswd
echo "vagrant ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/vagrant
sudo mkdir -p /home/vagrant/.ssh
sudo curl -fsSL https://raw.githubusercontent.com/hashicorp/vagrant/master/keys/vagrant.pub -o /home/vagrant/.ssh/authorized_keys
sudo chown -R vagrant:vagrant /home/vagrant/.ssh
sudo chmod 700 /home/vagrant/.ssh
sudo chmod 600 /home/vagrant/.ssh/authorized_keys


echo "[INFO] Activation de NetworkManager"
sudo systemctl enable NetworkManager
sudo systemctl start NetworkManager

sudo bash -c 'rm -f /etc/netplan/*.yaml'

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

