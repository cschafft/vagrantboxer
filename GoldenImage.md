# Installation de Packer

1. Telecharger le binaire Windows à partir de https://developer.hashicorp.com/packer/install (version actuelle : 1.13.1)
2. Extraire le binaire vers un dossier de votre machine (par exemple : C:\program files\packer)
3. Ajouter ce dossier au PATH Windows.
   

Attention, pour créer les images de références, je configure une IP statique dans le NAT (19.168.192.10). Il faut impérativement que ce subnet (et la passerelle 192.168.192.2) soit configuré dans vmware pour l'inferface vmnet8

# Objectifs

1. Créer une VM
2. Comprendre la séquence de création d'une image de référence (golden image)

# La structure d'un projet packer

Un projet **packer** va utiliser deux sous-dossiers :
1. http (=> pour servir les fichiers via un serveur web local)
2. scripts (=> pour configurer la VM)

A la racine de ce projet, nous trouvons un fichier .pkr.hcl qui est le point d'entrée de notre image à construire.

# Les étapes

1. Créer un dossier pour le projet de l'image de référence
2. Ajouter les sous-dossiers **http** et **scripts**
3. Créer (à partir d'un template ou non) le fichier de projet Packer avec l'extension **.pkr.hcl** 
4. A l'aide de **CMD**, initialiser le projet en utilisant la commander **packer init .**
5. A l'aide de **CMD**, construire le projet en utilisant la commander **packer build .**

# Le language HCL (Hashicorp Configuration Language)

## Structure

## Exemples

## Définition d'une variable

Au minimum, une variable a besoin d'un nom.
```terraform
variable "checksum" {}

```

Les constantes n'existant pas en langage HCL, il peut être utile de déclarer une variable avec une valeur par défaut.

```terraform
variable "checksum" {
  default = "..."
}

```

## Utilisation d'une variable



# Construction d'une image Ubuntu 24.04


## Boot command
