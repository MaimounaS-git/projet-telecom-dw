-- =====================================================
--   PROJET TELECOM - DATA WAREHOUSE (CDR ANALYSIS)
--   Schéma en étoile
-- =====================================================

-- ==============================
-- 1. Création des dimensions
-- ==============================

CREATE TABLE Dim_Abonnes (
    id_abonne INT AUTO_INCREMENT PRIMARY KEY,
    numero_tel VARCHAR(20) NOT NULL,
    type_abonnement VARCHAR(20), -- Postpayé / Prépayé
    date_activation DATE,
    ville VARCHAR(100)
);

CREATE TABLE Dim_Offres (
    id_offre INT AUTO_INCREMENT PRIMARY KEY,
    nom_forfait VARCHAR(100),
    prix DECIMAL(10,2),
    validite_jours INT
);

CREATE TABLE Dim_Antennes (
    id_antenne INT AUTO_INCREMENT PRIMARY KEY,
    localisation VARCHAR(150),
    ville VARCHAR(100),
    type_reseau VARCHAR(10), -- 4G / 5G
    capacite_max INT
);

CREATE TABLE Dim_Date (
    id_date INT AUTO_INCREMENT PRIMARY KEY,
    date_complete DATE,
    jour INT,
    semaine INT,
    mois INT,
    trimestre INT,
    annee INT
);

CREATE TABLE Dim_Heure (
    id_heure INT AUTO_INCREMENT PRIMARY KEY,
    heure INT,
    tranche_horaire VARCHAR(20) -- Jour / Nuit
);

-- ==============================
-- 2. Création de la table des faits
-- ==============================

CREATE TABLE Fait_Consommation (
    id_fait INT AUTO_INCREMENT PRIMARY KEY,

    id_abonne INT NOT NULL,
    id_offre INT NOT NULL,
    id_antenne INT NOT NULL,
    id_date INT NOT NULL,
    id_heure INT NOT NULL,

    type_consommation VARCHAR(10), -- Voix / Data

    duree_appel_sec INT DEFAULT 0,
    volume_data_mb DECIMAL(10,2) DEFAULT 0,
    montant_recharge DECIMAL(10,2) DEFAULT 0,

    FOREIGN KEY (id_abonne) REFERENCES Dim_Abonnes(id_abonne),
    FOREIGN KEY (id_offre) REFERENCES Dim_Offres(id_offre),
    FOREIGN KEY (id_antenne) REFERENCES Dim_Antennes(id_antenne),
    FOREIGN KEY (id_date) REFERENCES Dim_Date(id_date),
    FOREIGN KEY (id_heure) REFERENCES Dim_Heure(id_heure)
);