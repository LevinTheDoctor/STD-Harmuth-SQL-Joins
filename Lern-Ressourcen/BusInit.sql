DROP DATABASE IF EXISTS Bus;
CREATE DATABASE Bus CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE Bus;

Create Table Fahrer(
	PersNr INT unsigned,
	Name VARCHAR(60) NOT NULL,
	Vorname VARCHAR(40) NOT NULL, 
	GebDatum DATE NOT NULL,
	Telefon VARCHAR(30) NOT NULL,
	Primary Key(PersNr)
);

INSERT INTO Fahrer Values
(1, "Meier", "Manfred", "1950-07-02", "06958/512385"),
(2, "Müller", "Doris", "1954-03-22", "06253/654127"),
(3, "Scharf", "Wilhelm", "1960-11-03", "06157/12399"),
(4, "Niemand", "Josef", "1967-12-12", "06151/517989"),
(5, "Grieser", "Bianca", "1952-01-11", "06257/295509"),
(6, "Mayer", "Daniel", "1980-07-04", "06151/18564"),
(7, "Mayer", "Jonny", "1979-12-13", "06151/18564"),
(8, "Kornbrecher", "Kathi", "1993-08-13","06253/154377")
;

Create Table Bus(
	Kennzeichen VARCHAR(20) NOT NULL, 
	Bustyp VARCHAR(60) NOT NULL ,
	Baujahr YEAR NOT NULL, 
	AnzSitzplätze TINYINT UNSIGNED NOT NULL,
	Primary Key(Kennzeichen)
);

INSERT INTO Bus VALUES
("DA-AB 123", "Volkswagen 7HM", 1997, 20),
("DA-KK 007", "Mercedes Benz O 345", 1983, 40),
("DA-IK 009", "Mercedes Benz O 345", 1993, 40),
("F-AZ 1234", "Mercedes Benz O 303", 2000, 50),
("F-FH 1059", "Mercedes Benz O 510", 2003, 55),
("HH-BV 775", "Volvo Sideral", 2005, 60),
("MA-IN 248", "Mercedes Benz O 135", 2009, 70)
;

Create Table Fahrt(
	FID INT unsigned, 
	Datum DATE NOT NULL,
	Reisestart VARCHAR(60) NOT NULL, 
	`Dauer in Mins` INT UNSIGNED,
	Reiseziel VARCHAR(60) NOT NULL, 
	Preis DECIMAL(6,2) NOT NULL,
	Kennzeichen VARCHAR(20),
	PersNr INT UNSIGNED,
	Primary Key(FID), 
	Foreign Key(Kennzeichen) REFERENCES Bus(Kennzeichen),
	Foreign Key(PersNr) REFERENCES Fahrer(PersNr)
); 

INSERT INTO Fahrt(FID, Kennzeichen, PersNr, Datum, Preis, `Dauer in Mins`, Reisestart, Reiseziel) VALUES
(1,	"MA-IN 248", 2, "2013-06-21",	27.99,	480, "Mannheim", "Hamburg"),
(2,	"DA-KK 007", 6, "2013-08-08",	94.50,	1515, "Frankfurt", "Cannes"),
(3,"DA-KK 007", 6, "2013-08-10",	99.50,	1515, "Cannes", "Frankfurt"),
(4,	"DA-IK 009", 7, "2013-08-11",	94.50,	1515, "Frankfurt", "Cannes"),
(5,	"DA-IK 009", 7, "2013-08-12",	94.50,	1515, "Cannes", "Frankfurt"),
(6,	"F-AZ 1234", 4, "2013-08-14",	52.60,	840, "Florenz", "Darmstadt"),
(7, "DA-KK 007", 7, "2013-08-15",	48.98,	465, "Jena", "Köln"),
(8, "DA-KK 007", 7, "2013-08-16",	48.98,	465, "Köln", "Jena"),
(9, "DA-KK 007", 2, "2013-09-08",	99.50,	1515, "Frankfurt", "Cannes"),
(10, "DA-KK 007", 7, "2013-09-09",	94.50,	1515, "Cannes", "Frankfurt"),
(11, "MA-IN 248", 3, "2014-06-13",	72.50,	1020, "Bern", "Berlin"),
(12, "MA-IN 248", 3, "2014-06-18",	72.50,	1020, "Berlin", "Bern"),
(13, "DA-AB 123", 4, "2014-06-18",	24.99,	660, "München", "Dortmund"),
(14, "HH-BV 775", 1, "2014-07-12",	199.99,	2282, "München", "Moskau"),
(15, "HH-BV 775", 1, "2014-07-14",	199.99,	2282, "Moskau", "München"),
(16, "F-AZ 1234", 2, "2014-08-04",	58.98,	465, "Jena", "Köln"),
(17, "DA-KK 007", 6, "2014-08-01",	109.50,	1515, "Frankfurt", "Cannes"),
(18, "DA-KK 007", 6, "2014-08-04",	109.50,	1515, "Cannes", "Frankfurt"),
(19, "DA-IK 009", 7, "2014-08-11",	109.50,	1515, "Frankfurt", "Cannes"),
(20, "DA-IK 009", 7, "2014-08-13",	109.50,	1515, "Cannes", "Frankfurt"),
(21, "F-FH 1059", 5, "2014-08-18",	56.98,	515, "Jena", "Hamburg")
;


CREATE TABLE Kunde(
	KundenNr INT UNSIGNED,
	Vorname VARCHAR(40) NOT NULL, 
	Name VARCHAR(60) NOT NULL,
	Str VARCHAR(80) NOT NULL,
	HNr VARCHAR(20) NOT NULL,
	PLZ CHAR(5) NOT NULL,
	Ort VARCHAR(50) NOT NULL,
	TelNr VARCHAR(30),
	Stammkunde BOOLEAN DEFAULT false, 
	PRIMARY KEY(KundenNr)
);

INSERT INTO Kunde VALUES
(1, "Nico", "Beck", "Am Kaiserschlag", "20", "64358", "Darmstadt", "06151/789456", 1),
(2, "Johannes", "Struve", "Von-Kettler-Str.", "9b", "64297", "Darmstadt-Eberstadt", "06151/123456", 0),
(3, "Denis", "Pelzer", "Erfurterstr.", "29", "64372", "Ober-Ramstadt", "06154/421237", 1),
(4, "Lukas", "Frech", "Carl-Ullrich-Str.", "52", "64297", "Eberstadt", "06151/466347",	1),
(5, "Dominik", "Wach", "Woogstr.", "5", "64367", "Mühltal", "06151/979541", 1),
(6, "Martin", "Wurz", "Spessartstr.", "3", "64560", "Riedstadt", "06158/50379", 1),
(7, "Robert", "Christ", "Asternweg", "7", "64291", "Darmstadt", "06151/76873", 	1),
(8, "Lilly", "Gärtner", "Schondelle", "123b", "50668", "Köln", "0221/44672", 0),
(9, "Denis", "Pinter", "Heiliger Weg", "9", "44287", "Dortmund", "0177/123456", 1),
(10, "Christina", "Wedel", "Bahnhofstr.", "44", "59238", "Schwerte", "02304/334522", 0),
(11, "Elbeth", "Wedel", "Bahnhofstr.", "45", "59238", "Schwerte", "02304/334521", 1),
(12, "Claudia", "Sommerstedt", "Wellinghofer Amtsstr", "1", "44265", "Dortmund", "0231/461143", 1),
(13, "Martin", "Hamner", "Ruhrtalstr.", "12", "58239", "Schwerte", "0179/1233437", 0);

INSERT INTO Kunde(KundenNr, Vorname, Name, TelNr, Str, HNr, PLZ, Ort) VALUES
(17, "Mareike", "Stein", "0178-2278459", "In den Stämmen", "123c", "44265", "Dortmund"),
(18, "Gustav", "Stein", "01723344882", "Wipfelweg", "7", "44265", "Dortmund"),
(19, "Elke", "Staderman", "01772266999", "Thalberg", "21", "44265", "Dortmund"),
(20, "Uwe", "Winter", "+4917233332", "Ringbergweg", "12", "44287", "Dortmund"),
(21, "Claudia", "Peach", "+49175482279", "Lehmkuhle", "9b", "44287", "Dortmund"),
(22, "Kai", "Müller", "01762356221", "Markplatz", "4", "44265", "Dortmund"),
(23, "Saskia", "Keim", "+491777855232", "Sonnenstr", "56", "44139", "Dortmund"),
(24, "Evelyn", "Berg", "+491764543241", "Thalberg", "12b", "04924", "Bad Liebenwerda"),
(25, "Klaus", "Trenner", "0177-686821", "Amtsweg", "97", "44141", "Dortmund"),
(26, "Karl", "Wittkamp", "+4917225578", "Hörder Neumarkt", "18", "44225", "Dortmund"),
(27, "Silke", "Schönberg", "0177-686821", "Sandelholzweg", "1", "44265", "Dortmund"),
(28, "Elke", "Wedelmann", "01779873821", "Teutonenstraße", "15", "44225", "Dortmund"),
(29, "Simone", "Lüning", NULL, "Waldweg", "22", "58313", "Herdecke"),
(30, "Sigrid", "Schwanau", "+491727722634", "Wipfelweg", "11", "44265", "Dortmund")
;

CREATE TABLE bucht(
	KundenNr INT UNSIGNED,
	FID INT UNSIGNED,
	AnzPlätze INT UNSIGNED NOT NULL,
	PRIMARY KEY(KundenNr, FID),
	FOREIGN KEY(KundenNr) REFERENCES Kunde(KundenNr),
	FOREIGN KEY(FID) REFERENCES Fahrt(FID)
);

INSERT INTO bucht(FID, KundenNr, AnzPlätze) VALUES
(1,	3,	6),
(2,	6,	7),
(3,	2,	2),
(4,	2,	2),
(3,	1,	3),
(4,	1,	3),
(5,	5,	5),
(6,	5,	3),
(6, 6,  3),
(7, 1,  3),
(8, 1,  3),
(9, 2,  3),
(9, 3,  1), 
(10, 2,  3),
(10, 3,  1),
(12, 24, 3),
(19, 10, 1), 
(19, 17, 5), 
(20, 17, 5), 
(20, 10, 1), 
(9, 13,  2), 
(10, 13,  2), 
(13, 23, 2), 
(17, 28, 2), 
(12, 30, 1), 
(16, 17, 1), 
(13, 2,	2),
(14, 20,3),
(15, 20,3),
(5,	9,	5),
(16, 11,3),
(16,12, 3),
(7, 8, 3),
(8, 8, 3),
(9, 22, 1),
(10, 22, 1),
(14, 3, 7), 
(15, 3, 7), 
(1, 24, 3),
(19, 8, 1), 
(9, 7,  2), 
(13, 21, 2), 
(14, 28, 2), 
(15, 28, 2), 
(14, 30, 8), 
(15, 30, 8), 
(17, 17, 1), 
(18, 17, 1), 
(17, 7, 2), 
(18, 7, 2), 
(17, 9, 5), 
(18, 9, 5) 
;

