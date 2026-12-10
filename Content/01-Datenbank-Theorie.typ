#import "../Template/Lernzettel.typ": *
= Datenbank Architekturen
== Datenbank System
#abbildung(
  image("../Assets/DBM.png")
)
Ein Datenbank System bestet aus einer Zentralen Datenbank um Redundanzen und Inkonsistenet zu vermeiden. Eine Datenbank sollte unabhänig von Anwendungen sein. Um Datenorganisation zu erleichterten.

Eine Datenbank wird von einen #abk("DBMS") Verwaltet. Ein #abk("DBMS") hat folgende aufgaben:
- Kapzelung Speicherung & Verwaltung des Datenbestandes auf Basis des Datenmodells
- Sicherung der Datenintegrität
- Zugriffschutz durch Rechte- und Rollenmanagment samt Views
- Logging und Recovery Mechanismen
- Transaktion manamneg gemäß ACID
=== ACID - Atomcity Consistency Isolation Durabilty 
#stdtable(
  columns: (auto,auto),
  header: ([Eigenschaft],[Bedetung]),
  [Atomicity],[Alles oder nichts. eine transacktion wird nie teilweise ausgeführt],
  [Consistency],[Die Datebank ist vor un nach der Transaktion konsistent],
  [Isolation],[Gleichzeitige Transaktionen beeinflussen sich nicht.],
  [Durabilty],[Nach dem COMMIT sind dir anderung dauerhaft gespeichert.]

)
=== Transaktion
Eine Transaktion ist eine logisch zusammenhängende Gruppe von SQL-Befehlen, die vollständig oder gar nicht ausgeführt wird – z. B. eine Überweisung: abbuchen und gutschreiben.
== ANSI / SPARC Architektur
ANSI steht für #emph("American National Standards Institute") vergleichbar mit der Deutschen DIN. #emph("SPARC") sthet für Standards Planning And Requirements Committee – einem Ausschuss innerhalb von ANSI, von dem die Architektur stammt.
#abbildung(
  image("../Assets/ANSI-Sparc.png")
)
=== Interne Ebene 
Die interne Ebene ist das Fundament einer Datenbank. Hier liegt ein Datenbankmodell zugrunde, wie es im Kapitel _Datenbankmodelle_ besprochen wird. Auf dieser Ebene werden die Aspekte der physischen Speicherung festgelegt -- also _wie_ und _wo_ die Daten konkret abgelegt werden.
=== Konzeptionelle Ebene
Die konzeptionelle Ebene ist das Bindeglied zwischen der internen und der externen Ebene. Hier werden die Daten modelliert, beispielsweise über ein ER-Diagramm. Auf dieser Ebene wird das Datenbankschema festgelegt, ebenso das konzeptionelle Schema für `Primary Key`, `Foreign Key` sowie sonstige Regeln zur Sicherung der Datenkonsistenz.
=== Externen Ebene
Die externe Ebene definiert, wie Nutzer auf die Datenbank zugreifen. Dazu zählen User Interfaces, Anwendungs-APIs, Views sowie -- im Fall einer API -- das Äquivalent in Form von _Data Transfer Objects_ (`DTO`s). Hier können außerdem Plausibilitätsprüfungen und sonstige Integrationsregeln festgelegt werden. Auf dieser Ebene findet der `SQL`-Zugriff statt.

