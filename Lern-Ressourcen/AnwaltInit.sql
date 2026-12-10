/* 1 a) Tabellen-Reihenfolge (Wahrung der RI)
		Abteilung
		Mandant
		Leistung (braucht Abteilung)
		LeistungMandant (braucht Mandant + Leistung) */

/* 1 d) DDL-Skript, um DB inkl. Tabellen zu erstellen */	

DROP DATABASE IF EXISTS Anwalt26;
CREATE DATABASE Anwalt26 CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE Anwalt26;

CREATE TABLE `abteilung` (
  `ANr` int(10) UNSIGNED NOT NULL,
  `Name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `abteilung`
--

INSERT INTO `abteilung` (`ANr`, `Name`) VALUES
(1, 'Arbeitsrecht'),
(2, 'Kaufrecht'),
(3, 'Reiserecht'),
(4, 'Familienrecht'),
(5, 'Verkehrsrecht'),
(308, 'Strafrecht'),
(309, 'Irgendeinrecht'),
(700, 'Strafrecht'),
(701, 'Erbrecht'),
(1001, 'Regelrecht'),
(1002, 'Inselrecht'),
(1003, 'EDV-Recht'),
(1004, 'Voidrecht'),
(1100, 'Strafrecht'),
(1400, 'Strafrecht'),
(1401, 'Vertragsrecht'),
(1402, 'Erbrecht'),
(1905, 'Umweltsrecht');

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `leistung`
--

CREATE TABLE `leistung` (
  `LNr` int(10) UNSIGNED NOT NULL,
  `Bezeichnung` varchar(120) NOT NULL,
  `Kosten` decimal(10,2) NOT NULL,
  `AID` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `leistung`
--

INSERT INTO `leistung` (`LNr`, `Bezeichnung`, `Kosten`, `AID`) VALUES
(11, 'Erstberatung einfach', 180.00, NULL),
(12, 'Erstberatung detailliert', 230.00, NULL),
(13, 'Überprüfung Arbeitsvertrag', 350.50, 1),
(14, 'Überprüfung Kaufvertrag', 300.00, 2),
(15, 'Abmahnung Arbeit', 250.00, 1),
(16, 'Überprüfung Reisemängel', 220.00, 3),
(17, 'Überprüfung Kündigung', 300.00, 1),
(18, 'Verfassen Schriftstück', 250.00, NULL),
(20, 'Aufsetzen Ehevertrag', 800.50, 4),
(21, 'Prüfung Ehevertrag', 400.00, 4),
(30, 'Geltendmachen Kindesunterhalt', 600.00, 4),
(31, 'Blitzerfoto besprechen', 150.00, 5),
(32, 'Rotlicht-Verstoß', 300.00, 5),
(33, 'Vorfahrt genommen', 15000.00, 5),
(100, 'Kündigungsschutzklage', 200.00, 1),
(101, 'Gewährleistungsansprüche prüfen', 120.00, 2),
(102, 'Scheidungsverfahren', 80.00, 4),
(304, 'Überprüfung Erbschaftssteuer', 350.00, NULL),
(305, 'Erstberatung Strafrecht', 120.00, 308),
(306, 'Prüfung auf Schadensersatzansprüche', 300.00, 308),
(307, 'Sammlung von Beweisen', 500.00, 308),
(600, 'Rechtsberatung', 150.00, 3),
(601, 'Vertragsprüfung', 200.00, 3),
(602, 'Gerichtsvertretung', 500.00, 4),
(603, 'Beweisanalyse', 250.00, 1),
(604, 'Fallnachbereitung', 120.00, 2),
(700, 'Strafverteidigung', 850.00, 700),
(701, 'Vertretung vor Gericht ', 900.00, 700),
(702, 'Nebenklagevertretung', 600.00, 700),
(703, 'Verhandlung mit Staatsanwaltschaft', 500.00, 700),
(704, 'Haftprüfungsverfahren', 200.00, 700),
(705, 'Nachlassverwaltung', 350.00, 701),
(706, 'Erbscheinsanträge', 300.00, 701),
(707, 'Testamentsvollstreckung', 450.00, 701),
(800, 'FamilienRecht', 67.00, NULL),
(801, 'Bestechung', 700.00, NULL),
(802, 'LobbyArbeit', 500.00, NULL),
(803, 'AiAnwalt', 22.00, NULL),
(1001, 'Regeln', 67.00, 1001),
(1002, 'Insel-Mieten Vertragsbedingungen', 69.00, 1002),
(1003, 'Development Rechte', 75.00, 1003),
(1004, 'Modellierungs-Vertrag', 103.00, 1003),
(1005, 'Customizing Anfertigung', 250.00, 1003),
(1006, 'Regulierung Informieren', 840.00, 1001),
(1007, 'Pizza Vertragsinformationen', 5000.00, 1002),
(1100, 'Erstberatung einfach', 80.00, 1),
(1101, 'Überprüfung Arbeitsvertrag', 120.00, 1),
(1102, 'Überprüfung Reisemängel', 150.00, 3),
(1103, 'Überprüfung Kündigung', 100.00, 2),
(1104, 'Rechtsberatung Zivilrecht', 180.00, 1100),
(1400, 'Scheidungsberatung', 250.00, 4),
(1401, 'Sorgerechtsstreit', 400.00, 4),
(1402, 'Strafverteidigung', 800.00, 1400),
(1403, 'Kündigungsschutzklage', 500.00, 1),
(1404, 'Arbeitsvertragsprüfung', 200.00, 1),
(1405, 'Vertragserstellung', 350.00, 2),
(1406, 'Testamentserstellung', 300.00, 1402),
(1407, 'Erbschaftsberatung', 450.00, 1402),
(1930, 'Beratung Scheidung', 250.00, 4),
(1944, 'Beratung Reisegenemigung', 250.00, 3),
(1945, 'Aufsetzung Erbschreiben', 400.00, 4),
(1988, 'Überprüfung Erbschreiben', 200.00, 4);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `leistungmandant`
--

CREATE TABLE `leistungmandant` (
  `MID` int(10) UNSIGNED NOT NULL,
  `LNr` int(10) UNSIGNED NOT NULL,
  `Sitzung` int(10) UNSIGNED NOT NULL,
  `Datum` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `leistungmandant`
--

INSERT INTO `leistungmandant` (`MID`, `LNr`, `Sitzung`, `Datum`) VALUES
(1, 12, 1, '2020-01-01'),
(1, 17, 2, '2020-01-15'),
(1, 18, 2, '2020-01-15'),
(1, 18, 3, '2020-04-26'),
(2, 11, 1, '2020-01-15'),
(2, 18, 1, '2020-01-15'),
(3, 12, 1, '2020-02-24'),
(3, 13, 2, '2020-03-17'),
(3, 14, 2, '2020-03-17'),
(4, 12, 1, '2020-04-10'),
(5, 18, 1, '2020-04-10'),
(100, 100, 1, '2020-05-15'),
(100, 101, 2, '2020-05-20'),
(101, 102, 1, '2020-06-24'),
(300, 305, 1, '2025-02-05'),
(300, 307, 2, '2025-03-05'),
(301, 306, 1, '2025-02-12'),
(302, 307, 1, '2025-02-24'),
(600, 603, 1, '1983-11-12'),
(601, 600, 1, '1983-11-13'),
(602, 600, 1, '1984-07-02'),
(602, 604, 2, '1984-07-10'),
(604, 602, 2, '1983-12-05'),
(604, 603, 1, '1983-12-01'),
(609, 602, 1, '1984-07-05'),
(609, 603, 2, '1984-07-06'),
(700, 700, 1, '2024-01-15'),
(700, 701, 2, '2024-01-16'),
(700, 702, 3, '2024-01-20'),
(702, 705, 1, '2024-01-17'),
(702, 706, 1, '2024-01-21'),
(703, 704, 1, '2024-01-22'),
(703, 706, 1, '2024-01-18'),
(704, 700, 2, '2024-01-19'),
(705, 705, 1, '2024-01-23'),
(705, 707, 2, '2024-01-24'),
(800, 801, 1, '2024-03-15'),
(801, 801, 2, '2024-04-01'),
(801, 802, 1, '2024-03-16'),
(802, 800, 1, '2024-03-20'),
(803, 800, 1, '2024-03-21'),
(804, 800, 2, '2024-04-10'),
(807, 803, 1, '2024-05-03'),
(808, 800, 1, '2024-06-01'),
(809, 802, 1, '2024-06-02'),
(810, 800, 1, '2024-06-01'),
(811, 800, 3, '2024-07-04'),
(812, 803, 1, '2024-08-01'),
(1001, 1001, 1, '2026-03-18'),
(1002, 1002, 2, '2026-03-24'),
(1003, 1002, 3, '2026-03-24'),
(1004, 1003, 4, '2026-03-24'),
(1004, 1004, 5, '2026-03-24'),
(1005, 1004, 6, '2026-03-24'),
(1006, 1002, 7, '2026-03-24'),
(1006, 1005, 7, '2026-03-24'),
(1007, 1002, 8, '2026-03-24'),
(1007, 1007, 9, '2026-03-24'),
(1008, 1003, 11, '2026-03-24'),
(1008, 1007, 10, '2026-03-24'),
(1009, 1006, 12, '2026-03-24'),
(1100, 1100, 1, '2026-01-10'),
(1101, 1101, 1, '2026-01-11'),
(1102, 1102, 1, '2026-01-12'),
(1103, 1103, 1, '2026-01-13'),
(1104, 1104, 1, '2026-02-15'),
(1400, 1400, 1, '2024-01-15'),
(1401, 1400, 1, '2024-01-16'),
(1402, 1402, 1, '2024-01-17'),
(1403, 1402, 1, '2024-01-18'),
(1404, 1400, 1, '2024-01-19'),
(1405, 1402, 3, '2024-01-22'),
(1405, 1405, 1, '2024-01-20'),
(1405, 1405, 2, '2024-01-21'),
(1406, 1402, 1, '2024-01-24'),
(1406, 1405, 2, '2024-01-23'),
(1600, 14, 1, '2026-03-18'),
(1601, 12, 1, '2026-03-19'),
(1602, 16, 2, '2026-03-17'),
(1603, 11, 1, '2026-03-23'),
(1603, 11, 2, '2026-03-23'),
(1604, 12, 1, '2026-03-23');

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `mandant`
--

CREATE TABLE `mandant` (
  `MID` int(10) UNSIGNED NOT NULL,
  `NName` varchar(100) NOT NULL,
  `VName` varchar(90) NOT NULL,
  `E-Mail` varchar(200) NOT NULL,
  `Gender` enum('m','w','d','k.A.') NOT NULL,
  `GebOrt` varchar(100) DEFAULT NULL,
  `GebDat` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `mandant`
--

INSERT INTO `mandant` (`MID`, `NName`, `VName`, `E-Mail`, `Gender`, `GebOrt`, `GebDat`) VALUES
(1, 'Schmidt', 'Carsten', 'c1schmidt@gmx.de', 'm', 'Unna', '1993-12-05'),
(2, 'Berg', 'Annika', 'ABerg@gmx.de', 'w', 'Dortmund', '1980-02-01'),
(3, 'Sprung', 'Trude', 'TrudiSprung@gmail.com', 'w', 'Schwerte', '1966-03-16'),
(4, 'Walter', 'Sybille', 'test', 'k.A.', 'Dortmund', '1996-12-31'),
(5, 'Hohl', 'Lisa', 'hohl@web.de', 'd', 'Bochum', '1997-01-15'),
(6, 'Schmidt', 'Elke', 'elke@udo.edu', 'w', NULL, '1970-08-15'),
(7, 'Stuhl', 'Hanna', 'Hanna2Stuhl@web.de', 'w', 'Dortmund', '1970-08-12'),
(100, 'Müller', 'Hajo', 'hajo.mueller@hotmail.com', 'm', NULL, '1985-03-23'),
(101, 'Neuer', 'Kimberly', 'kimberly.neuer@outlook.de', 'w', NULL, '1999-07-17'),
(300, 'Sturm', 'Milena', 'miSturm@gmail.com', 'w', 'Hagen', '1999-01-01'),
(301, 'Kainz', 'Mustafa', 'muKa@gmx.de', 'm', 'Wellerlooi', '1995-02-02'),
(302, 'Jelinek', 'Isabel', 'isJe@gmx.de', 'm', 'Düsseldorf', '2000-05-14'),
(303, 'Geiger', 'Mehmet', 'meGe@gmx.de', 'm', 'Frankfurt', '1980-08-20'),
(600, 'Byers', 'Will', 'will.byers@hawkins.com', 'm', 'Hawkins', '1971-03-22'),
(601, 'Byers', 'Will', 'jonathan.byers@hawkins.com', 'm', 'Hawkins', '1967-11-15'),
(602, 'Hopper', 'Jim', 'jim.hooper@hawkins.com', 'm', 'Hawkins', '1942-09-24'),
(603, 'Wheeler', 'Mike', 'mike.wheeler@hawkins.com', 'm', 'Hawkins', '1971-04-07'),
(604, 'Wheeler', 'Nancy', 'nancy.wheeler@hawkins.com', 'w', 'Hawkins', '1969-11-20'),
(605, 'Sinclair', 'Lukas', 'lukas.sinclair@hawkins.com', 'm', 'Hawkins', '1971-06-10'),
(606, 'Henderson', 'Dustin', 'dustin.henderson@hauwkins.com', 'm', 'Hawkins', '1971-05-30'),
(607, 'Mayfield', 'Max', 'max.mayfield@hawkins.com', 'w', 'California', '1971-08-15'),
(608, 'Hargrove', 'Billy', 'billy.hargrove@hawkins.com', 'm', 'Calfornia', '1967-03-29'),
(609, 'Hooper', 'Jane', 'eleven@hawkins.com', 'w', 'Hawkins', '1971-02-15'),
(610, 'Harringtion', 'Steven', 'steve.harrington@hawkins.com', 'm', 'Hawkins', '1966-07-04'),
(700, 'Müller', 'Anna', 'anna.mueller@mail.de', 'w', 'Unna', '1990-05-14'),
(701, 'Schmidt', 'Thomas', 'thomas.schmidt@mail.de', 'm', 'Dortmund', '1985-09-22'),
(702, 'Weber', 'Laura', 'laura.weber@mail.de', 'w', 'Schwerte', '1995-12-03'),
(703, 'Fischer', 'Daniel', 'daniel.fischer@mail.de', 'm', 'Dortmund', '1978-03-30'),
(704, 'Wagner', 'Sophie', 'sophie.wagner@mail.de', 'w', 'Bochum', '2000-07-18'),
(705, 'Becker', 'Jonas', 'jonas.becker@mail.de', 'm', 'Unna', '1992-11-09'),
(706, 'Hoffmann', 'Mia', 'mia.hoffmann@mail.de', 'w', 'Dortmund', '1988-01-25'),
(800, 'Wick', 'John', 'DogLover3d@robux.de', 'm', 'NewYork', '1976-10-01'),
(801, 'Wanye', 'Bruce', 'CEO@Wayne-Enterprise.us', 'm', 'Gotham', '1980-07-01'),
(802, 'Kent', 'Clark', 'Kent@Daily-Planet.us', 'm', 'Krypton', '1979-06-03'),
(803, 'Lane', 'Loise', 'Lane@Daily-Planet.us', 'w', 'Metroplis', '1979-08-24'),
(804, 'McClain', 'John', 'J.MacClain@Police.gov', 'm', 'Los Angeles', '1960-04-05'),
(805, 'House', 'Robert', 'r.house@robco.us', 'm', 'New Vegas', '2050-05-04'),
(806, 'Davis', 'Terry', 't.davis@tempel-os.dev', 'm', 'Palop Alto', '1970-04-03'),
(807, 'Sponge', 'Bob', 'sponge.bob@krustycrab.bb', 'm', 'BikniBottom', '2005-05-03'),
(808, 'Skywalker', 'Luke', 'Luke@Rebbeilon.and', 'm', 'Corousant', '1974-10-01'),
(809, 'Skywalker', 'Anakine', 'DarthVader@Empeier.ds', 'm', 'Tatoien', '1944-10-01'),
(810, 'Skywalker', 'Liea', 'Liea@Rebbeilon.and', 'w', 'Corousant', '1974-10-01'),
(811, 'Kenobi', 'Obi-Wan', 'ObiKenobi@Jedi.cs', 'm', 'Stewjon', '1934-10-01'),
(812, 'Yoda', 'Baby', 'babyyoda@Jedi.cs', 'm', 'Dagobah ', '1800-10-01'),
(1001, 'Ana', 'Bolika', 'anabolika@cp.de', 'w', 'Unna', '1967-06-07'),
(1002, 'Jeffrey', 'Epstein', 'thebigstein@yahoo.com', 'm', 'Saint James', '1953-01-20'),
(1003, 'Sean Diddy', 'Comes', 'diddyparty@gmail.com', 'm', 'New York', '1969-11-04'),
(1004, 'Terry', 'Davis', 'holyC@cia.com', 'm', 'Heaven', '1969-12-15'),
(1005, 'Peter', 'Chen', 'chen@erm.com', 'm', 'China', '1947-01-03'),
(1006, 'Julian', 'Giering', 'juliandiddled@gmail.com', 'm', 'Unna', '2006-04-07'),
(1007, 'Ben', 'Netanyahu', 'bigben@idf.com', 'm', 'Tel Aviv', '1949-10-21'),
(1008, 'Josip Broz', 'Tito', 'tito@dario.com', 'm', 'Jugoslavien', '1892-05-07'),
(1009, 'Andrew', 'Tate', 'alphamale@tate.com', 'm', 'Matrix', '1986-12-01'),
(1100, 'Müller', 'Anna', 'anna.mueller@email.de', 'w', 'Dortmund', '1990-05-14'),
(1101, 'Schmidt', 'Lukas', 'lukas.schmidt@email.de', 'm', 'Unna', '1985-09-22'),
(1102, 'Klein', 'Sophie', 'sophie.klein@email.de', 'w', 'Hamm', '1993-12-03'),
(1103, 'Becker', 'Jonas', 'jonas.becker@email.de', 'm', 'Kamen', '1988-07-19'),
(1104, 'Weber', 'Clara', 'clara.weber@email.de', 'w', 'Dortmund', '1992-03-18'),
(1400, 'Müller', 'Anna', 'anna.mueller@mail.de', 'w', 'Unna', '1990-05-14'),
(1401, 'Schmidt', 'Peter', 'Peter.schmidt@mail.de', 'm', 'Dortmund', '1985-09-22'),
(1402, 'Weber', 'Laura', 'laura.weber@mail.de', 'w', 'Schwerte', '1995-12-03'),
(1403, 'Fischer', 'Daniel', 'daniel.fischer@mail.de', 'm', 'Dortmund', '1978-03-30'),
(1404, 'Wagner', 'Sophie', 'sophie.wagner@mail.de', 'w', 'Menden', '2000-07-18'),
(1405, 'Becker', 'Jona', 'Jona.becker@mail.de', 'm', 'Unna', '1992-11-09'),
(1406, 'Hoffmann', 'Karla', 'Karla.hoffmann@mail.de', 'w', 'Dortmund', '1988-01-25'),
(1600, 'Georg', 'Hans', 'Hans.Georg@gmail.com', 'm', 'Unna', '1999-03-22'),
(1601, 'Bender', 'Sven', 'Sven.Bender@gmx.com', 'm', 'Stuckenborstel', '1997-04-25'),
(1602, 'Musterfrau', 'Maxime', 'Maxime.Musterfrau@gmail.com', 'w', 'Musterstadt', '2006-02-02'),
(1603, 'Kleber', 'Klaus', 'Klaus.Kleber@gmx.com', 'm', 'München', '1967-12-15'),
(1604, 'Müller', 'Nils', 'Nils.Müller@gmx.com', 'm', 'Stuttgart', '2000-01-01'),
(1605, 'Schmidt', 'Lisa', 'Lisa.Schmidt@gmail.com', 'w', 'Leipzig', '1998-07-08'),
(1700, 'Nixdafür', 'Erkan', 'ErkanNixdafür@gmx.de', 'm', NULL, '2000-01-01'),
(1701, 'Reinströmen', 'Lasse', 'LasseReinströmen@gmx.de', 'm', NULL, '1992-06-13'),
(1702, 'Putt', 'Volker', 'VolkerPutt@gmx.de', 'm', NULL, '2009-04-25'),
(1703, 'Mustermann', 'Max', 'MaxMustermann@gmx.de', 'm', NULL, '1992-05-03'),
(1704, 'Zufall', 'Rainer', 'RainerZufall@gmx.de', 'm', NULL, '2007-05-15'),
(1705, 'Buktu', 'Tim', 'TimBuktu@gmx.de', 'm', NULL, '2002-02-22');

--
-- Indizes der exportierten Tabellen
--

--
-- Indizes für die Tabelle `abteilung`
--
ALTER TABLE `abteilung`
  ADD PRIMARY KEY (`ANr`);

--
-- Indizes für die Tabelle `leistung`
--
ALTER TABLE `leistung`
  ADD PRIMARY KEY (`LNr`),
  ADD KEY `AID` (`AID`);

--
-- Indizes für die Tabelle `leistungmandant`
--
ALTER TABLE `leistungmandant`
  ADD PRIMARY KEY (`MID`,`LNr`,`Sitzung`),
  ADD KEY `LNr` (`LNr`);

--
-- Indizes für die Tabelle `mandant`
--
ALTER TABLE `mandant`
  ADD PRIMARY KEY (`MID`);

--
-- Constraints der exportierten Tabellen
--

--
-- Constraints der Tabelle `leistung`
--
ALTER TABLE `leistung`
  ADD CONSTRAINT `leistung_ibfk_1` FOREIGN KEY (`AID`) REFERENCES `abteilung` (`ANr`);

--
-- Constraints der Tabelle `leistungmandant`
--
ALTER TABLE `leistungmandant`
  ADD CONSTRAINT `leistungmandant_ibfk_1` FOREIGN KEY (`MID`) REFERENCES `mandant` (`MID`),
  ADD CONSTRAINT `leistungmandant_ibfk_2` FOREIGN KEY (`LNr`) REFERENCES `leistung` (`LNr`);
COMMIT;

