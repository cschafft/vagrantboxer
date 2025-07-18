#!/bin/bash
set -euxo pipefail

echo "[INFO] Personnalisation des interfaces utilisateur"

# Variables
USER="packer"
DBUS_ADDR="unix:path=/run/user/1000/bus"
SU_CMD="sudo -u $USER DBUS_SESSION_BUS_ADDRESS=$DBUS_ADDR"

# Fond d'écran


#sudo mv /tmp/wallpaper.png /usr/share/backgrounds/custom/wallpaper.png
#$SU_CMD gsettings set org.gnome.desktop.background picture-uri "file:///usr/share/backgrounds/custom/wallpaper.png"

# Raccourci F1 => Terminal
$SU_CMD gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "['/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/f1/']"
$SU_CMD gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/f1/ name 'Terminal'
$SU_CMD gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/f1/ command 'gnome-terminal'
$SU_CMD gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/f1/ binding 'F1'

# Dock en bas, fond transparent
$SU_CMD gsettings set org.gnome.shell.extensions.dash-to-dock dock-position 'BOTTOM'
$SU_CMD gsettings set org.gnome.shell.extensions.dash-to-dock background-opacity 0.5
$SU_CMD gsettings set org.gnome.shell.extensions.dash-to-dock transparency-mode 'FIXED'
 
  
# Configuration du terminal GNOME
echo "[INFO] Configuration du terminal GNOME (taille, couleurs, palette)"

PROFILE_ID=$($SU_CMD gsettings get org.gnome.Terminal.ProfilesList default | tr -d "'")

$SU_CMD gsettings set "org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/" default-size-columns 140
$SU_CMD gsettings set "org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/" default-size-rows 50

$SU_CMD gsettings set "org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/" use-theme-colors false
$SU_CMD gsettings set "org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/" background-color '#1E1E2E'
$SU_CMD gsettings set "org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/" foreground-color '#D9E0EE'
$SU_CMD gsettings set "org.gnome.Terminal.Legacy.Profile:/org/gnome/terminal/legacy/profiles:/:$PROFILE_ID/" palette \
"['#000000', '#ff5555', '#50fa7b', '#f1fa8c', '#bd93f9', '#ff79c6', '#8be9fd', '#bbbbbb', '#44475a', '#ff6e6e', '#69ff94', '#ffffa5', '#d6acff', '#ff92df', '#a4ffff', '#ffffff']"


sudo -u packer dbus-launch dconf dump / | sudo tee /etc/skel/.dconf-dump.ini > /dev/null

echo "[INFO] Injection du dconf de base dans /etc/skel"
sudo mkdir -p /etc/skel/.config/autostart
sudo tee /etc/skel/.config/autostart/restore-dconf.desktop > /dev/null <<EOF
[Desktop Entry]
Type=Application
Exec=bash -c 'dbus-launch dconf load / < ~/.dconf-dump.ini'
Hidden=false
X-GNOME-Autostart-enabled=true
Name=Restore GNOME settings
EOF