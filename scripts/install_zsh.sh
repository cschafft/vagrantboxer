#!/bin/bash
set -eux

# 1. Créer le compte lab si nécessaire et le rendre sudoer
id lab &>/dev/null || sudo useradd -m -s /usr/bin/zsh lab
echo 'lab:123456' | sudo chpasswd
sudo usermod -aG sudo lab

# 2. Installer les paquets nécessaires
sudo apt update --fix-missing
sudo apt-get install -y zsh zsh-autosuggestions zsh-syntax-highlighting git curl

# 3. Cloner zsh-autocomplete si non présent
ZSH_AUTO_DIR="/usr/share/zsh-autocomplete"
if [ ! -d "$ZSH_AUTO_DIR" ]; then
  sudo git clone --depth 1 https://github.com/marlonrichert/zsh-autocomplete "$ZSH_AUTO_DIR"
  sudo chown -R root:root "$ZSH_AUTO_DIR"
fi

# 4. Copier le .zshrc
sudo mv /tmp/.zshrc /home/lab/.zshrc
sudo chown lab:lab /home/lab/.zshrc

# 5. Définir Zsh comme shell par défaut
sudo chsh -s /usr/bin/zsh lab

# 6. Installer Starship sans confirmation pour 'lab'
# Télécharger Starship manuellement
TMPDIR=$(mktemp -d)
cd "$TMPDIR"
curl -sSLo starship.tar.gz https://github.com/starship/starship/releases/latest/download/starship-x86_64-unknown-linux-musl.tar.gz
tar -xzf starship.tar.gz

# Copier le binaire (avec sudo)
sudo mv starship /usr/local/bin/
sudo chmod +x /usr/local/bin/starship

# Nettoyer
cd /
rm -rf "$TMPDIR"


# 7. Injecter la ligne starship init si elle n'existe pas
ZSHRC_PATH="/home/lab/.zshrc"
STARSHIP_INIT='eval "$(starship init zsh)"'
if ! grep -Fxq "$STARSHIP_INIT" "$ZSHRC_PATH"; then
  echo "$STARSHIP_INIT" | sudo tee -a "$ZSHRC_PATH" > /dev/null
  sudo chown lab:lab "$ZSHRC_PATH"
fi

# 8. Copier la configuration starship
sudo -u lab mkdir -p /home/lab/.config
sudo mv /tmp/starship.toml /home/lab/.config/starship.toml
sudo chown lab:lab /home/lab/.config/starship.toml
