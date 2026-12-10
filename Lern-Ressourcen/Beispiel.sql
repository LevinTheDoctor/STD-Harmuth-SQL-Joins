-- =============================================================
-- Beispiel-Datenbank: Personal <-> Abteilung (SQL-Joins)
-- ERM:  Personal (NC) -- zugeordnet_zu -- (C) Abteilung
--       -> eine Abteilung hat 0..n Mitarbeiter (NC)
--       -> ein Mitarbeiter gehoert zu 0..1 Abteilung (C)
-- =============================================================

DROP DATABASE IF EXISTS Beispiel;

CREATE DATABASE Beispiel CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE Beispiel;

-- -------------------------------------------------------------
-- Tabelle Abteilung
-- Hinweis: Laut RDM ist AbtName NOT NULL. In den Beispieldaten
-- hat Abteilung 11 aber den Namen NULL, deshalb ist die Spalte
-- hier NULL-faehig, damit sich die Originaldaten einspielen lassen.
-- -------------------------------------------------------------
CREATE TABLE `Abteilung` (
    `AbtNr`   SMALLINT UNSIGNED NOT NULL,
    `AbtName` VARCHAR(60)       NULL,
    PRIMARY KEY (`AbtNr`)
) ENGINE = InnoDB;

-- -------------------------------------------------------------
-- Tabelle Personal
-- AbtNr darf NULL sein (Kardinalitaet C: Mitarbeiter ohne Abteilung)
-- -------------------------------------------------------------
CREATE TABLE `Personal` (
    `Id`    INT UNSIGNED      NOT NULL,
    `NName` VARCHAR(90)       NOT NULL,
    `VName` VARCHAR(70)       NOT NULL,
    `AbtNr` SMALLINT UNSIGNED NULL,
    PRIMARY KEY (`Id`),
    CONSTRAINT `fk_personal_abteilung`
        FOREIGN KEY (`AbtNr`) REFERENCES `Abteilung` (`AbtNr`)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE = InnoDB;

-- -------------------------------------------------------------
-- Daten Abteilung
-- 1, 7, 10, 11 = Originaldaten aus der Aufgabe
-- 10 (EDV), 12 (Forschung) und 15 (Recht) haben keine Mitarbeiter
-- -> interessant fuer RIGHT JOIN / Abteilungen ohne Personal
-- -------------------------------------------------------------
INSERT INTO `Abteilung` (`AbtNr`, `AbtName`) VALUES
    (1,  'Einkauf'),
    (2,  'Vertrieb'),
    (3,  'Marketing'),
    (5,  'Buchhaltung'),
    (7,  'Personal'),
    (8,  'Lager'),
    (10, 'EDV'),
    (11, NULL),
    (12, 'Forschung'),
    (15, 'Recht');

-- -------------------------------------------------------------
-- Daten Personal
-- Id 1-5 = Originaldaten aus der Aufgabe
-- Mitarbeiter mit AbtNr NULL (5, 11, 17)
-- -> interessant fuer LEFT JOIN / Personal ohne Abteilung
-- -------------------------------------------------------------
INSERT INTO `Personal` (`Id`, `NName`, `VName`, `AbtNr`) VALUES
    (1,  'Naumann',   'Steve',   1),
    (2,  'Baumann',   'Janine',  1),
    (3,  'Hartmann',  'Heike',   7),
    (4,  'Naumann',   'Jens',    11),
    (5,  'Traumann',  'Else',    NULL),
    (6,  'Schulz',    'Thomas',  2),
    (7,  'Becker',    'Lisa',    2),
    (8,  'Fischer',   'Markus',  2),
    (9,  'Wagner',    'Sabine',  3),
    (10, 'Hoffmann',  'Peter',   5),
    (11, 'Koch',      'Anna',    NULL),
    (12, 'Richter',   'Michael', 5),
    (13, 'Klein',     'Julia',   7),
    (14, 'Wolf',      'Stefan',  8),
    (15, 'Schröder',  'Claudia', 8),
    (16, 'Neumann',   'Tobias',  8),
    (17, 'Schwarz',   'Laura',   NULL),
    (18, 'Zimmermann','Daniel',  1),
    (19, 'Braun',     'Katrin',  3),
    (20, 'Krüger',    'Felix',   11);
