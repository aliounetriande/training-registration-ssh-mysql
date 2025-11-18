# Notes SSH / WSL / MySQL

Ces notes me servent de mémo pour reproduire l’environnement que j’ai mis en place :
- Windows + WSL (Ubuntu)
- serveur SSH actif dans Ubuntu
- accès au système via SSH
- accès à MySQL en ligne de commande

L’idée est de pouvoir rejouer facilement la même configuration plus tard ou sur une autre machine.

---

## 1. Contexte

- OS principal : Windows 10/11  
- WSL : Ubuntu (installé avec `wsl --install -d Ubuntu`)  
- Rôle d’Ubuntu : simuler un petit serveur Linux sur lequel tourner SSH et MySQL
- Accès : soit directement via le terminal WSL, soit en SSH (comme si c’était une machine distante)

---

## 2. Démarrage et statut du serveur SSH

Installer le serveur SSH (si ce n’est pas déjà fait) :

```bash
sudo apt update
sudo apt install openssh-server -y
