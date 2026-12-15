
--  Saisie d'une panne ana moto
INSERT INTO panne (id_moto, date_debut, date_fin, description)
VALUES (1, '2026-12-10', '2026-12-15', 'Probleme de moteur');


--  Motos disponibles à une date
SELECT *
FROM moto
WHERE id NOT IN (
    SELECT id_moto
    FROM panne
    WHERE date_debut <= '2026-12-13'
    AND (date_fin >= '2026-12-13' OR date_fin IS NULL)
);


--  Taux de pannes par mois par moto
SELECT
    m.immatriculation,
    MONTH(p.date_debut) AS mois,
    SUM(DATEDIFF(p.date_fin, p.date_debut) + 1) AS jours_panne,
    SUM(DATEDIFF(p.date_fin, p.date_debut) + 1) / 25 * 100 AS taux_panne
FROM moto m
JOIN panne p ON m.id = p.id_moto
WHERE YEAR(p.date_debut) = 2026
GROUP BY m.id, MONTH(p.date_debut);




--  Cas testé : panne mifanitsaka sur deux mois
INSERT INTO panne (id_moto, date_debut, date_fin, description)
VALUES (1, '2026-01-28', '2026-02-05', 'Panne moteur');

--  Test d'une panne à cheval sur deux mois
SELECT
    m.immatriculation,
    'Janvier' AS mois,
    DATEDIFF('2026-01-31', p.date_debut) + 1 AS jours_panne,
    (DATEDIFF('2026-01-31', p.date_debut) + 1) / 25 * 100 AS taux
FROM panne p
JOIN moto m ON m.id = p.id_moto
WHERE p.date_debut <= '2026-01-31'
AND p.date_fin >= '2026-01-01'

UNION ALL

SELECT
    m.immatriculation,
    'Fevrier' AS mois,
    DATEDIFF(p.date_fin, '2026-02-01') + 1 AS jours_panne,
    (DATEDIFF(p.date_fin, '2026-02-01') + 1) / 25 * 100 AS taux
FROM panne p
JOIN moto m ON m.id = p.id_moto
WHERE p.date_debut <= '2026-02-28'
AND p.date_fin >= '2026-02-01';