# Pré-requis
- VMWare Workstation Pro 17 (todo lien)
- Interface de provider **vmware_desktop** (todo lien)
- Vagrant 2.4.7 (todo lien)

# Création de la VM de référence (golden image)

Cet article détaillera les points suivants :

1. [Configuration de VMWare](#préparation-de-la-vm-sous-vmware)
2. [Installation d'Ubuntu 24.04](#installation-dubuntu-2404)
3. Customisation de Ubuntu
4. [Ajout des impératifs Vagrant](#ajout-des-impératifs-vagrant)
5. Export de la VM vers une box et ajout de la box dans le catalogue local
6. Test d'import en utilisant un Vagrantfile

## Préparation de la VM sous VMWare
![image](./images/1_new_vm.png)
![image](./images/2_new_vm_hardware_compatibility.png)
![image](./images/3_new_vm_os.png)
![image](./images/4_new_vm_easy_install_cred.png)
![image](./images/5_new_vm_name.png)
![image](./images/6_new_vm_cpu.png)
![image](./images/7_new_vm_memory.png)
![image](./images/8_new_vm_network.png)
![image](./images/9_new_vm_scsi_controller.png)
![image](./images/10_new_vm_disk_type.png)
![image](./images/11_new_vm_disk_selection.png)
![image](./images/12_new_vm_disk_capacity.png)
![image](./images/13_new_vm_disk_file.png)
![image](./images/14_new_vm_ready_to_create.png)
![image](./images/15_new_vm_mitigation_side_channel_warning.png)


## Installation d'Ubuntu 24.04
![image](./images/1_ubuntu_install.png)
![image](./images/2_ubuntu_install_accessibility.png)
![image](./images/3_ubuntu_install_keyboard.png)
![image](./images/4_ubuntu_install_internet_wired.png)
![image](./images/5_ubuntu_install_skip_update.png)
![image](./images/6_ubuntu_install_not_try.png)
![image](./images/7_ubuntu_install_interactive.png)
![image](./images/8_ubuntu_default_selection.png)
![image](./images/9_ubuntu_proprietary_software.png)
![image](./images/10_ubuntu_automatic_partitions.png)
![image](./images/11_ubuntu_computer_name.png)
![image](./images/12_ubuntu_timezone.png)
![image](./images/13_ubuntu_review.png) 
![image](./images/14_ubuntu_restart.png) 

## Customisation d'Ubuntu 24.04

### Installation des VM Tools

But : meilleure résolution d'écran et copier-coller.

```bash
sudo apt update
sudo apt upgrade
sudo apt install -y open-vm-tools open-vm-tools-desktop
sudo reboot
```

Après le reboot, vous constaterez que l'affichage de la VM s'adapte à la fenêtre et que le copier-coller de texte et de fichiers fonctionne.

### Raccourci F1 pour le terminal gnome

Par défaut le raccourci pour ouvrir un terminal est **CTRL+ALT+T**, nous allons définir un nouveau raccourci

### Esthétisme

Afin de personaliser la docking, nous utiliserons les outils gnome-tweaks et gnome-shell-extension-manager.

```bash
sudo apt install gnome-tweaks gnome-shell-extension-manager
```

Pour reporter ces changements à tout nouvel utilisateur (par exemple si l'on crée un compte lab plus tard), il faut copier les préférences bash et le profil dans le squelette.
```bash
cp /home/vagrant/.bashrc /etc/skel/.bashrc
cp /home/vagrant/.profile /etc/skel/.profile
```


# Ajout des impératifs Vagrant

## Installation de OpenSSH


```bash
sudo apt update
sudo apt install -y openssh-server
sudo systemctl enable ssh
sudo systemctl start ssh
```

Ajout de la clé publique :
```bash
sudo apt install curl
mkdir -p ~/.ssh
chmod 700 ~/.ssh
curl -o ~/.ssh/authorized_keys https://raw.githubusercontent.com/hashicorp/vagrant/main/keys/vagrant.pub
chown -R vagrant:vagrant ~/.ssh
```

## Passwordless Sudo
Cette étape est très importante car Vagrant va établir une connexion avec la VM à provisionner en mode non-intéractif. Il ne pourra donc pas saisir un mot de passe pour confirmer l'accès à sudo.

```bash
echo "vagrant ALL=(ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/vagrant
```

Pour confirmer que cela fonctionne bien, il suffit de lancer la commande **sudo apt update** et constater que le mot de passe n'a pas été demandé.


# Export de la VM vers une box
Todo : La box est un tarball des fichiers 

Une fois la tarball faite, on peut l'ajouter au dépôt local à l'aide de la commande suivante lancée depuis le terminal Windows (CMD)

```batch
vagrant box add ubuntu_24_04 ubuntu_24_04_golden_image.box --provider=vmware_desktop --force
```



# Lister toutes les box
// todo

# Tester avec un Vagrantfile

```ruby
# ==========================================================
# Auteur      : Section ALL (adapté par CSR)
#
# OS          : Ubuntu 24.04
# Contenu     : Ce vagrantfile provisionne une VM avec Docker
#               dams le but de mettre en place un swarm.
# Date        : 04.07.2025
# Version     : 1.0
# ==========================================================

# Constantes :
VM_BOX = "ubuntu_24_04"
VM_HOSTNAME = "vm-lab-347-local-01"
VM_NAME = "vm-lab-347-local-01"
VM_CPUS = 2
VM_MEMORY = 4096

Vagrant.configure("2") do |config|
  

  config.vm.box = VM_BOX  
  config.vm.network "private_network", type: "dhcp"
  config.vm.hostname = VM_HOSTNAME

  config.vm.provider "vmware_desktop" do |vmware|
    vmware.memory = VM_MEMORY
    vmware.cpus = VM_CPUS
    vmware.gui = false
    vmware.allowlist_verified = true
    vmware.vmx["displayName"] = VM_NAME
  end
end


```