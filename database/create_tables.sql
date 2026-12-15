
CREATE DATABASE cooperative_livraison;
USE cooperative_livraison;

-- 1. DEPOTS
CREATE TABLE depot (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255)
);

-- 2. ZONES DE LIVRAISON
CREATE TABLE zone (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

-- Distance entre un dépôt et une zone
CREATE TABLE distance_zone (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    distance_km DECIMAL(8,2) NOT NULL,

    FOREIGN KEY (id_depot) REFERENCES depot(id),
    FOREIGN KEY (id_zone) REFERENCES zone(id),

    UNIQUE (id_depot, id_zone)
);

-- 3. MOTOS
CREATE TABLE moto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(30) NOT NULL UNIQUE,
    marque VARCHAR(100),
    modele VARCHAR(100)
);

-- 4. LIVREURS
CREATE TABLE livreur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(30)
);

-- 5. TOURNEES
CREATE TABLE tournee (
    id INT AUTO_INCREMENT PRIMARY KEY,

    id_moto INT NOT NULL,
    id_livreur INT NOT NULL,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,

    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,

    distance_km DECIMAL(8,2) NOT NULL,
    recette DECIMAL(12,2) NOT NULL DEFAULT 0,
    carburant DECIMAL(12,2) NOT NULL DEFAULT 0,

    FOREIGN KEY (id_moto) REFERENCES moto(id),
    FOREIGN KEY (id_livreur) REFERENCES livreur(id),
    FOREIGN KEY (id_depot) REFERENCES depot(id),
    FOREIGN KEY (id_zone) REFERENCES zone(id),

    CHECK (date_fin > date_debut),
    CHECK (distance_km >= 0),
    CHECK (recette >= 0),
    CHECK (carburant >= 0)
);

-- 6. PANNES DES MOTOS
CREATE TABLE panne (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE DEFAULT NULL,
    description TEXT,

    FOREIGN KEY (id_moto) REFERENCES moto(id),

    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

-- 7. PARAMETRES DES SALAIRES
-- Chaque modification crée une nouvelle ligne.
CREATE TABLE parametre_salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,

    versement_minimum DECIMAL(12,2) NOT NULL,
    taux_bas DECIMAL(5,2) NOT NULL,
    taux_haut DECIMAL(5,2) NOT NULL,

    date_application DATE NOT NULL UNIQUE,

    CHECK (versement_minimum >= 0),
    CHECK (taux_bas >= 0 AND taux_bas <= 100),
    CHECK (taux_haut >= 0 AND taux_haut <= 100)
);

-- 8. HISTORIQUE DES SALAIRES
CREATE TABLE salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,

    id_livreur INT NOT NULL,
    id_moto INT NOT NULL,
    date_salaire DATE NOT NULL,

    versement DECIMAL(12,2) NOT NULL,
    taux_applique DECIMAL(5,2) NOT NULL,
    montant_salaire DECIMAL(12,2) NOT NULL,

    id_parametre INT NOT NULL,

    FOREIGN KEY (id_livreur) REFERENCES livreur(id),
    FOREIGN KEY (id_moto) REFERENCES moto(id),
    FOREIGN KEY (id_parametre) REFERENCES parametre_salaire(id),

    UNIQUE (id_livreur, id_moto, date_salaire)
);
