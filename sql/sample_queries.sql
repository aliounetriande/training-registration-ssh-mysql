-- Exemples de requêtes sur la base "formation_db"
-- Ces requêtes servent surtout d'exercice pour manipuler les tables.

USE formation_db;

-- 1) Voir tous les apprenants
SELECT *
FROM apprenant;

-- 2) Liste des formations
SELECT *
FROM formation;

-- 3) Inscriptions avec nom de l'apprenant et titre de la formation
SELECT 
    i.id,
    a.nom AS apprenant,
    f.titre AS formation,
    i.date_inscription,
    i.statut
FROM inscription AS i
JOIN apprenant AS a ON i.apprenant_id = a.id
JOIN formation AS f ON i.formation_id = f.id;

-- 4) Inscriptions confirmées uniquement
SELECT 
    a.nom,
    f.titre,
    i.date_inscription
FROM inscription AS i
JOIN apprenant AS a ON i.apprenant_id = a.id
JOIN formation AS f ON i.formation_id = f.id
WHERE i.statut = 'confirmée';

-- 5) Nombre d'inscriptions par formation
SELECT 
    f.titre,
    COUNT(i.id) AS nb_inscriptions
FROM formation AS f
LEFT JOIN inscription AS i ON i.formation_id = f.id
GROUP BY f.id, f.titre;

-- 6) Nombre d'apprenants par pays
SELECT 
    pays,
    COUNT(*) AS nb_apprenants
FROM apprenant
GROUP BY pays;
