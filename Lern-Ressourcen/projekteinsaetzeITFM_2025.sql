SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Datenbank: `projekteinsaetze`
--

DROP DATABASE IF EXISTS projekteinsaetze;
CREATE DATABASE projekteinsaetze CHARACTER SET latin1 COLLATE latin1_general_cs;
USE projekteinsaetze;

-- --------------------------------------------------------
-- Tabellenstruktur
-- --------------------------------------------------------

CREATE TABLE `abteilungen` (
  `AbtNr` int(2) NOT NULL,
  `AbtName` varchar(40) COLLATE latin1_general_cs NOT NULL,
  `AbtLeiter` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_cs;

CREATE TABLE `mitarbeiter` (
  `PersNr` int(3) NOT NULL,
  `Nachname` varchar(40) COLLATE latin1_general_cs NOT NULL,
  `Vorname` varchar(40) COLLATE latin1_general_cs NOT NULL,
  `Beruf` varchar(50) COLLATE latin1_general_cs DEFAULT NULL,
  `Gehalt` decimal(10,2) NOT NULL,
  `AbtNr` int(2) NOT NULL,
  `ProjektNr` int(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_cs;

CREATE TABLE `projekte` (
  `ProjektNr` int(4) NOT NULL,
  `ProjektName` varchar(50) COLLATE latin1_general_cs NOT NULL,
  `ProjektLeiter` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_cs;



INSERT INTO `abteilungen` (`AbtNr`, `AbtName`, `AbtLeiter`) VALUES
(10, 'Einkauf', 41),
(15, 'Vertrieb', 15),
(20, 'Produktion', 4),
(21, 'Finanzbuchhaltung', 14),
(22, 'Instandsetzung', 1),
(23, 'Informatik', 9),
(24, 'Personal', 60),
(25, 'Recht', 61),
(30, 'Qualitätsmanagement', 62),
(40, 'Logistik', 63),
(50, 'IT-Sicherheit', 64),
(60, 'Forschung', 65),
(70, 'Marketing', 66),
(80, 'Controlling', 67),
(90, 'Rezeption', 12);  


INSERT INTO `mitarbeiter` (`PersNr`, `Nachname`, `Vorname`, `Beruf`, `Gehalt`, `AbtNr`, `ProjektNr`) VALUES
(1, 'Meier', 'Peter', 'Techniker', 2354.55, 22, 2),
(2, 'Sturm', 'Egon', 'Laborant', 2466.87, 20, 3),
(3, 'Sommer', 'Erna', 'Techniker', 2354.55, 20, 2),
(4, 'Fischer', 'Fritz', 'Laborant', 2466.87, 20, 2),
(5, 'Schmidt', 'Jupp', 'Techniker', 2354.55, 20, 3),
(6, 'Müller', 'Werner', 'Programmierer', 3244.77, 23, 3),
(7, 'Klages', 'Ludwig', 'DB-Entwickler', 3000.00, 23, 3),
(8, 'Nietzsche', 'Frieda', 'Programmierer', 2354.55, 23, 3),
(9, 'Wolf', 'Fritz', 'DB-Entwickler', 4000.00, 23, 3),
(10, 'Fuchs', 'Hanna', 'Sekretärin', 2388.05, 23, NULL),
(11, 'Hermann', 'Jan', 'Programmierer', 4305.77, 23, 3),
(12, 'Wend', 'Petra', 'Sekretärin', 2388.05, 21, NULL),
(13, 'Kant', 'Immanuel', 'Buchhalter', 2756.66, 21, NULL),
(14, 'Lamm', 'Simon', 'Buchhalter', 2899.72, 21, 3),
(15, 'Meitner', 'Lise', 'Verkäufer', 8564.64, 15, 3),
(16, 'Lang', 'Fritz', 'Verkäufer', 5656.32, 15, NULL),
(17, 'Merrick', 'John', 'Verkäufer', 3443.77, 15, 3),
(18, 'Booth', 'Frank', 'Verkäufer', 6544.87, 15, NULL),
(19, 'Lecter', 'Hannibal', 'Verkäufer', 1433.88, 15, NULL),
(20, 'Hahn', 'Otto', 'Verkäufer', 2458.56, 15, NULL),
(21, 'Heisenberg', 'Werner', 'Verkäufer', 2899.72, 15, NULL),
(22, 'Schrödinger', 'Otto', 'Verkäufer', 2354.55, 15, NULL),
(23, 'Curie', 'Marie', 'Verkäufer', 2899.72, 15, NULL),
(24, 'Curie', 'Pierre', 'Verkäufer', 4000.00, 15, NULL),
(25, 'Planck', 'Max', 'Verkäufer', 3000.00, 15, NULL),
(26, 'Bacon', 'Francis', 'Programmierer', 3244.77, 23, 3),
(27, 'Kinski', 'Klaus', 'DB-Entwickler', 3000.00, 23, NULL),
(28, 'Peters', 'Peter', 'Programmierer', 2354.55, 23, 3),
(29, 'Newton', 'Isaac', 'DB-Entwickler', 4000.00, 23, NULL),
(30, 'Leibniz', 'Gottfried', 'Programmierer', 2388.05, 23, NULL),
(31, 'Thales', 'Egon', 'DB-Entwickler', 4305.77, 23, 2),
(32, 'Trümmer', 'Atomfred', 'Programmierer', 3244.77, 23, 2),
(33, 'Fallada', 'Elfriede', 'DB-Entwickler', 3000.00, 23, 3),
(34, 'Kohl', 'Jupp', 'Programmierer', 2354.55, 23, 3),
(35, 'Gemüse', 'Edeltrud', 'DB-Entwickler', 4000.00, 23, 3),
(36, 'Kanns', 'Hans', 'Programmierer', 2388.05, 23, 3),
(37, 'Zimmer', 'Wendelin', 'Techniker', 2354.55, 22, 2),
(38, 'Hansen', 'Erna', 'Techniker', 2354.55, 22, 2),
(39, 'Franse', 'Fridolin', 'Techniker', 2354.55, 22, 2),
(40, 'Müller', 'Fritz', 'Techniker', 2354.55, 22, 2),
(41, 'Hopp', 'Hans-Klaus', 'Prokurist', 9200.00, 10, NULL),
(42, 'Schnallenberg', 'Ingeborg', 'Einkäufer', 4400.00, 10, NULL),
(43, 'Leimbach', 'Johann', 'Einkäufer', 3900.00, 10, NULL),
(44, 'Hund', 'Johanna', 'Einkäufer', 3100.00, 22, NULL),
(45, 'Schmidt', 'Erna', 'DB-Entwickler', 2354.55, 20, 3),
(46, 'Kaiser', 'Julia', 'HR-Managerin', 4200.00, 24, 13),
(47, 'Becker', 'Tom', 'Recruiter', 3500.00, 24, 13),
(48, 'Schulz', 'Nina', 'Juristin', 5200.00, 25, 14),
(49, 'Brandt', 'Uwe', 'Qualitätsmanager', 4800.00, 30, 10),
(50, 'Graf', 'Sven', 'Logistikplaner', 3600.00, 40, 12),
(51, 'Keller', 'Mira', 'Fahrer', 2800.00, 40, NULL),
(52, 'Voigt', 'Arne', 'Sicherheitsanalyst', 5400.00, 50, 9),
(53, 'Horn', 'Lea', 'Pentester', 6000.00, 50, 9),
(54, 'Dietrich', 'Paul', 'Controller', 5100.00, 80, NULL),
(55, 'Baum', 'Rita', 'Controllerin', 4900.00, 80, 11),
(56, 'Schneider', 'Lena', 'Marketing', 3700.00, 70, NULL),
(57, 'Wiese', 'Kai', 'Marketing', 3400.00, 70, 7),
(58, 'Jäger', 'Olaf', 'Forscher', 6200.00, 60, 4),
(59, 'Berger', 'Timo', 'Forscher', 5900.00, 60, 4),
(60, 'Kaiser', 'Julia', 'Leiterin Personal', 6500.00, 24, 13),
(61, 'Albrecht', 'Sophie', 'Chefjuristin', 7200.00, 25, 14),
(62, 'Brandt', 'Uwe', 'Leiter QM', 7000.00, 30, 10),
(63, 'Graf', 'Sven', 'Leiter Logistik', 6800.00, 40, 12),
(64, 'Voigt', 'Arne', 'CISO', 8200.00, 50, 9),
(65, 'Jäger', 'Olaf', 'Leiter Forschung', 7500.00, 60, 4),
(66, 'Schneider', 'Lena', 'Leiterin Marketing', 6800.00, 70, 7),
(67, 'Dietrich', 'Paul', 'Leiter Controlling', 7600.00, 80, 11),
(68, 'Winter', 'Annika', 'Softwarearchitektin', 7200.00, 23, 7),
(69, 'Fröhlich', 'Ben', 'DevOps-Engineer', 6400.00, 23, 8),
(70, 'Aydin', 'Emre', 'Tester', 3800.00, 23, 8),
(71, 'Nguyen', 'Linh', 'iOS-Entwicklerin', 5800.00, 23, 7),
(72, 'Kowalski', 'Piotr', 'Android-Entwickler', 5600.00, 23, 7),
(73, 'Silva', 'Ana', 'Datenbankadmin', 6100.00, 23, 4),
(74, 'Weiss', 'Carla', 'Einkäuferin', 4100.00, 10, NULL),
(75, 'Yilmaz', 'Can', 'Einkäufer', 3900.00, 10, 5),
(76, 'Maier', 'Nora', 'Buchhalterin', 3200.00, 21, 11),
(77, 'Hoffmann', 'Pete', 'Prüfer', 3600.00, 21, 11),
(78, 'Pohl', 'Julian', 'Produktion', 3000.00, 20, NULL),
(79, 'Seidel', 'Kurt', 'Produktion', 3100.00, 20, 2),
(80, 'Lorenz', 'Mona', 'Produktion', 3050.00, 20, 2),
(81, 'Otto', 'Ralf', 'Instandhalter', 3300.00, 22, 2),
(82, 'Klein', 'Heike', 'Instandhalterin', 3350.00, 22, NULL),
(83, 'Bauer', 'Tina', 'Projektassistenz', 3200.00, 23, 5),
(84, 'Zimmermann', 'Jan', 'Scrum Master', 5500.00, 23, 7),
(85, 'Schwarz', 'Marie', 'Data Engineer', 6700.00, 23, 4),
(86, 'Weber', 'Jon', 'Sicherheitsberater', 5900.00, 50, 9),
(87, 'Kern', 'Laura', 'Qualitätsprüferin', 4200.00, 30, 10),
(88, 'Schulte', 'Dirk', 'Fahrer', 2800.00, 40, NULL),
(89, 'Ulrich', 'Kira', 'Juristin', 5100.00, 25, NULL),
(90, 'Ziegler', 'Mats', 'Werkstudent', 1500.00, 70, NULL);

INSERT INTO `projekte` (`ProjektNr`, `ProjektName`, `ProjektLeiter`) VALUES
(2, 'Hochleistungsdrucker', 1),
(3, 'Abonnement Fakturierung', 14),
(4, 'Data Warehouse', 6),
(5, 'CRM Einführung', 15),
(6, 'Shop Relaunch', 68),            
(7, 'Mobile App', 84),
(8, 'Automatisiertes Testen', 70),
(9, 'Zero Trust Rollout', 64),
(10, 'ISO 9001 Audit', 62),
(11, 'E-Rechnung', 67),
(12, 'Tourenplanung', 63),
(13, 'HR Suite', 60),
(14, 'Dokumentenmanagement', 61);

-- --------------------------------------------------------
-- Indizes
-- --------------------------------------------------------

ALTER TABLE `abteilungen`
  ADD PRIMARY KEY (`AbtNr`),
  ADD KEY `AbtLeiter` (`AbtLeiter`);

ALTER TABLE `mitarbeiter`
  ADD PRIMARY KEY (`PersNr`),
  ADD KEY `AbtNr` (`AbtNr`),
  ADD KEY `ProjektNr` (`ProjektNr`);

ALTER TABLE `projekte`
  ADD PRIMARY KEY (`ProjektNr`),
  ADD KEY `ProjektLeiter` (`ProjektLeiter`);

-- --------------------------------------------------------
-- AUTO_INCREMENT
-- --------------------------------------------------------

ALTER TABLE `mitarbeiter`
  MODIFY `PersNr` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=200;

-- --------------------------------------------------------
-- Constraints (nach den Inserts)
-- --------------------------------------------------------

ALTER TABLE `abteilungen`
  ADD CONSTRAINT `abteilungen_leiter_fk` FOREIGN KEY (`AbtLeiter`) REFERENCES `mitarbeiter` (`PersNr`);

ALTER TABLE `mitarbeiter`
  ADD CONSTRAINT `mitarbeiter_abteilungen_fk` FOREIGN KEY (`AbtNr`) REFERENCES `abteilungen` (`AbtNr`),
  ADD CONSTRAINT `mitarbeiter_projekte_fk` FOREIGN KEY (`ProjektNr`) REFERENCES `projekte` (`ProjektNr`);

ALTER TABLE `projekte`
  ADD CONSTRAINT `projekte_leiter_fk` FOREIGN KEY (`ProjektLeiter`) REFERENCES `mitarbeiter` (`PersNr`);

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
