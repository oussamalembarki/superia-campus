-- ============================================================
-- Base de donnees "gestion_ecole" (MySQL 8)
-- ATTENTION : le script SUPPRIME la base gestion_ecole si elle existe
-- ============================================================
DROP DATABASE IF EXISTS gestion_ecole;
CREATE DATABASE gestion_ecole CHARACTER SET utf8mb4;
USE gestion_ecole;

-- 1) Administrateur
CREATE TABLE admin (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    email         VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe  CHAR(64)     NOT NULL
);

-- 2) Professeurs
CREATE TABLE professeur (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(50)  NOT NULL,
    prenom        VARCHAR(50)  NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe  CHAR(64)     NOT NULL
);

-- 3) Etudiants
CREATE TABLE etudiant (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(50)  NOT NULL,
    prenom        VARCHAR(50)  NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe  CHAR(64)     NOT NULL
);

-- 4) Matieres : chaque matiere a au plus un professeur
CREATE TABLE matiere (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(100) NOT NULL UNIQUE,
    coefficient     INT          NOT NULL,
    volume_horaire  INT          NOT NULL,          -- heures par mois
    taux_horaire    DECIMAL(8,2) NOT NULL,          -- DH par heure
    professeur_id   INT NULL,
    CHECK (coefficient > 0),
    CHECK (volume_horaire >= 0),
    CHECK (taux_horaire >= 0),
    FOREIGN KEY (professeur_id) REFERENCES professeur(id) ON DELETE SET NULL
);

-- 5) Inscriptions : quel etudiant suit quelle matiere, avec sa note
CREATE TABLE inscription (
    etudiant_id  INT NOT NULL,
    matiere_id   INT NOT NULL,
    note         DECIMAL(4,2) NULL,                 -- NULL = pas encore notee
    PRIMARY KEY (etudiant_id, matiere_id),
    CHECK (note BETWEEN 0 AND 20),
    FOREIGN KEY (etudiant_id) REFERENCES etudiant(id) ON DELETE CASCADE,
    FOREIGN KEY (matiere_id)  REFERENCES matiere(id)  ON DELETE CASCADE
);

-- 6) Messages d'un etudiant vers un professeur
CREATE TABLE message (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    etudiant_id    INT NOT NULL,
    professeur_id  INT NOT NULL,
    sujet          VARCHAR(150) NOT NULL,
    contenu        TEXT         NOT NULL,
    date_envoi     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (etudiant_id)   REFERENCES etudiant(id)   ON DELETE CASCADE,
    FOREIGN KEY (professeur_id) REFERENCES professeur(id) ON DELETE CASCADE
);

-- ===================== Donnees de test ======================
INSERT INTO admin (email, mot_de_passe) VALUES
('admin@ecole.ma', SHA2('admin123', 256));

INSERT INTO professeur (nom, prenom, email, mot_de_passe) VALUES
('Alaoui',  'Karim', 'k.alaoui@ecole.ma',  SHA2('prof123', 256)),
('Bennani', 'Salma', 's.bennani@ecole.ma', SHA2('prof123', 256));

INSERT INTO etudiant (nom, prenom, email, mot_de_passe) VALUES
('Idrissi', 'Yassine', 'y.idrissi@ecole.ma', SHA2('etu123', 256)),
('Tazi',    'Imane',   'i.tazi@ecole.ma',    SHA2('etu123', 256)),
('Naciri',  'Omar',    'o.naciri@ecole.ma',  SHA2('etu123', 256));

INSERT INTO matiere (nom, coefficient, volume_horaire, taux_horaire, professeur_id) VALUES
('Java EE',          3, 20, 200.00, 1),
('Base de donnees',  2, 15, 180.00, 1),
('Reseaux',          1, 10, 150.00, 2);

INSERT INTO inscription (etudiant_id, matiere_id, note) VALUES
(1, 1, 15.00), (1, 2, 12.00), (1, 3, NULL),
(2, 1, 17.00), (2, 3, 14.00),
(3, 2,  9.50);
