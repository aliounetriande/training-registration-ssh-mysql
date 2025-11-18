-- Initialisation de la base de données "formation_db"

-- On supprime la base si elle existe déjà pour repartir proprement
DROP DATABASE IF EXISTS formation_db;
CREATE DATABASE formation_db;
USE formation_db;

-- Table des apprenants
CREATE TABLE apprenant (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    pays VARCHAR(100)
);

-- Table des formations
CREATE TABLE formation (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL
);

-- Table des inscriptions (relation apprenant <-> formation)
CREATE TABLE inscription (
    id INT AUTO_INCREMENT PRIMARY KEY,
    apprenant_id INT NOT NULL,
    formation_id INT NOT NULL,
    date_inscription DATE NOT NULL,
    statut VARCHAR(50) NOT NULL,
    FOREIGN KEY (apprenant_id) REFERENCES apprenant(id),
    FOREIGN KEY (formation_id) REFERENCES formation(id)
);

-- Données de test pour pouvoir jouer rapidement avec des requêtes

INSERT INTO apprenant (nom, email, pays) VALUES
('Awa Diop', 'awa@example.com', 'Sénégal'),
('Issa Traoré', 'issa@example.com', 'Burkina Faso'),
('Fatoumata Koné', 'fatou@example.com', 'Côte d''Ivoire');

INSERT INTO formation (titre, date_debut, date_fin) VALUES
('Initiation au marketing digital', '2025-12-01', '2025-12-03'),
('Atelier création de contenu', '2025-12-10', '2025-12-10'),
('Formation community management', '2026-01-05', '2026-01-07');

INSERT INTO inscription (apprenant_id, formation_id, date_inscription, statut) VALUES
(1, 1, '2025-11-20', 'confirmée'),
(2, 1, '2025-11-21', 'en attente'),
(2, 2, '2025-11-25', 'confirmée'),
(3, 3, '2025-12-15', 'annulée');
