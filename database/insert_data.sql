
-- DEPOTS
INSERT INTO depot (nom, adresse) VALUES
('Depot Analakely', 'Analakely'),
('Depot Ivandry', 'Ivandry');

-- ZONES
INSERT INTO zone (nom) VALUES
('Analakely'),
('Ivandry'),
('Ankorondrano'),
('Ambohijatovo');

-- DISTANCES
INSERT INTO distance_zone (id_depot, id_zone, distance_km) VALUES
(1, 2, 8.5),
(1, 3, 6.0),
(1, 4, 3.5),
(2, 1, 8.5),
(2, 3, 4.0),
(2, 4, 7.0);

-- MOTOS
INSERT INTO moto (immatriculation, marque, modele) VALUES
('1234 TAA', 'Honda', 'Wave'),
('2345 TAA', 'Yamaha', 'Crypton'),
('3456 TAA', 'Suzuki', 'Smash');

-- LIVREURS
INSERT INTO livreur (nom, prenom, telephone) VALUES
('Rakoto', 'Jean', '0340000001'),
('Rabe', 'Paul', '0340000002'),
('Rasoa', 'Marie', '0340000003');

-- TOURNEES
-- La distance correspond à l'aller-retour.

INSERT INTO tournee
(id_moto, id_livreur, id_depot, id_zone,
 date_debut, date_fin, distance_km, recette, carburant)
VALUES
(1, 1, 1, 2, '2026-12-01 08:00:00', '2026-12-01 09:30:00', 17, 30000, 8000),
(1, 1, 1, 3, '2026-12-01 10:00:00', '2026-12-01 11:00:00', 12, 20000, 5000),
(2, 2, 1, 4, '2026-12-01 08:30:00', '2026-12-01 09:30:00', 7, 15000, 4000),
(3, 3, 2, 1, '2026-12-01 09:00:00', '2026-12-01 10:30:00', 17, 25000, 7000),

(1, 1, 1, 2, '2026-12-02 08:00:00', '2026-12-02 09:30:00', 17, 35000, 9000),
(2, 2, 1, 3, '2026-12-02 09:00:00', '2026-12-02 10:00:00', 12, 18000, 5000),
(3, 3, 2, 4, '2026-12-02 10:00:00', '2026-12-02 11:00:00', 14, 22000, 6000);

-- PANNES
INSERT INTO panne (id_moto, date_debut, date_fin, description) VALUES
(1, '2026-12-05', '2026-12-07', 'Problème moteur'),
(2, '2026-12-10', '2026-12-11', 'Problème de frein'),
(3, '2026-12-15', NULL, 'En réparation');

-- PARAMETRES INITIAUX
INSERT INTO parametre_salaire
(versement_minimum, taux_bas, taux_haut, date_application)
VALUES
(50000, 8, 25, '2026-12-01');
