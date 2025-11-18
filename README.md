# Training Registration Manager (SSH + MySQL)

Ce dépôt contient un petit projet que j’ai réalisé pour me familiariser avec :
- l’accès à un serveur Linux (via WSL et SSH) ;
- l’installation et l’utilisation de MySQL en ligne de commande ;
- la création d’un schéma de base de données simple pour gérer des inscriptions à des formations.

L’idée est de disposer d’un environnement minimal que je peux réutiliser pour m’entraîner à écrire des requêtes SQL et manipuler une base depuis le terminal.

## Objectifs

- Installer un environnement Linux sous Windows (WSL + Ubuntu).
- Accéder à la machine Linux en SSH.
- Installer MySQL.
- Créer une base de données `formation_db` avec trois tables :
  - `apprenant`
  - `formation`
  - `inscription`
- Tester quelques requêtes SQL “métier” (jointures, filtrages, agrégations).

## Prérequis

- Windows 10/11 avec WSL activé.
- Ubuntu installé dans WSL.
- Git installé dans Ubuntu.
- MySQL installé sur Ubuntu.

## Installation rapide

1. Cloner le dépôt (une fois qu’il est sur GitHub) :

```bash
git clone https://github.com/<ton-user>/training-registration-ssh-mysql.git
cd training-registration-ssh-mysql
