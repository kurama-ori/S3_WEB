
-- (1)
SELECT
    m.marque AS marque,
    l.prenom AS prenom_livreur,
    t.date_debut AS date_debut_tournee,
    t.date_fin AS date_fin_tournee
FROM tournee t
JOIN livreur l ON t.id_livreur = l.id
JOIN moto m ON t.id_moto = m.id;


-- (1)-a
SELECT
    m.marque AS marque,
    l.prenom AS livreur,
    DATE(t.date_debut) AS jour,
    SUM(t.distance_km) AS distance_parcourue
FROM tournee t
JOIN livreur l ON t.id_livreur = l.id
JOIN moto m ON t.id_moto = m.id
GROUP BY DATE(t.date_debut), m.marque, l.prenom;


-- (1)-b
SELECT
    DATE(t.date_debut) AS jour,
    m.marque AS marque,
    l.prenom AS livreur,
    SUM(t.recette) AS montant_recette
FROM tournee t
JOIN livreur l ON t.id_livreur = l.id
JOIN moto m ON t.id_moto = m.id
GROUP BY DATE(t.date_debut), m.marque, l.prenom;


-- (1)-c
SELECT
    m.marque AS marque,
    l.prenom AS livreur,
    DATE(t.date_debut) AS jour,
    SUM(t.carburant) AS carburant_total
FROM tournee t
JOIN livreur l ON t.id_livreur = l.id
JOIN moto m ON t.id_moto = m.id
GROUP BY DATE(t.date_debut), l.prenom;


-- (2)
SELECT
    m.marque AS marque,
    SUM(t.recette) AS recette_total_moto,
    SUM(t.carburant) AS carburant_total_moto,
    (SUM(t.recette) - SUM(t.carburant)) AS benefice
FROM tournee t
JOIN moto m ON t.id_moto = m.id
GROUP BY m.marque;


-- (3)
SELECT
    DATE(t.date_debut) AS jour,
    SUM(t.recette) AS recette_total_moto,
    SUM(t.carburant) AS carburant_total_moto,
    (SUM(t.recette) - SUM(t.carburant)) AS benefice
FROM tournee t
GROUP BY DATE(t.date_debut);


-- (4)
SELECT
    DATE(t.date_debut) AS jour,
    t.id AS tourne,
    SUM(t.recette) AS recette_total_moto,
    SUM(t.carburant) AS carburant_total_moto,
    (SUM(t.recette) - SUM(t.carburant)) AS benefice
FROM tournee t
GROUP BY DATE(t.date_debut)
ORDER BY benefice DESC
LIMIT 1;
