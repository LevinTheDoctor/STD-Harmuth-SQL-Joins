#import "../Template/Lernzettel.typ": *
= SQL-Joins
== Warum braucht man einen Join?
Durch die Normalisierung werden Daten auf mehrere Tabellen verteilt, damit keine Redundanzen entstehen. Statt den Abteilungsnamen bei jedem Mitarbeiter zu speichern, steht in der Tabelle `Personal` nur die `AbtNr` als `Foreign Key`. Der Name selbst steht einmal in der Tabelle `Abteilung`.

Für eine Auswertung müssen die Daten wieder zusammengeführt werden. Genau das macht ein Join: Er verbindet die Zeilen zweier Tabellen über eine Bedingung, meist `Primary Key = Foreign Key`. Das Ergebnis enthält Spalten aus *beiden* Tabellen.

#beispiel(title: [Mitarbeiter mit Abteilungsname (DB `Beispiel`)])[
  ```sql
  SELECT p.VName, p.NName, a.AbtName
  FROM Personal p
  INNER JOIN Abteilung a ON p.AbtNr = a.AbtNr;
  ```
  Vorname und Nachname stehen in `Personal`, der Abteilungsname in `Abteilung`. Ohne Join kommt man nicht an beide gleichzeitig.
]

#merksatz[
  Ein Join wird verwendet, wenn im Ergebnis Spalten aus *mehreren Tabellen* angezeigt werden sollen.
]

== Wann nutzt man ein Subselect?
Ein Subselect (Unterabfrage) ist ein `SELECT` innerhalb eines anderen `SELECT`. Die innere Abfrage liefert einen Wert oder eine Liste, mit der die äußere Abfrage weiterarbeitet. Sinnvoll ist das vor allem in drei Fällen:

=== Die zweite Tabelle dient nur als Filter
Werden im Ergebnis nur Spalten aus *einer* Tabelle gebraucht und die zweite Tabelle wird nur zum Prüfen benötigt, ist ein Subselect mit `IN` oder `EXISTS` meist lesbarer. Außerdem entstehen keine doppelten Zeilen.

#beispiel(title: [Abteilungen, die mindestens einen Mitarbeiter haben])[
  ```sql
  SELECT AbtName
  FROM Abteilung
  WHERE AbtNr IN (SELECT AbtNr FROM Personal);
  ```
  Mit einem Join würde z. B. _Einkauf_ dreimal erscheinen, weil drei Mitarbeiter dort arbeiten. Man bräuchte zusätzlich `DISTINCT`.
]

=== Vergleich mit einem berechneten Wert
Soll mit einem Ergebnis einer Aggregatfunktion (`AVG`, `MAX`, `MIN`, …) verglichen werden, geht das nicht direkt im `WHERE`. Der Wert wird deshalb vorher im Subselect berechnet.

#beispiel(title: [Mitarbeiter mit überdurchschnittlichem Gehalt (DB `projekteinsaetze`)])[
  ```sql
  SELECT Nachname, Vorname, Gehalt
  FROM mitarbeiter
  WHERE Gehalt > (SELECT AVG(Gehalt) FROM mitarbeiter);
  ```
]

=== Prüfen, ob etwas _nicht_ vorhanden ist
Fragen wie „Welche Abteilungen haben keine Mitarbeiter?“ lassen sich mit `NOT EXISTS` sehr direkt formulieren. Alternativ geht auch ein `LEFT JOIN … WHERE … IS NULL`.

#beispiel(title: [Abteilungen ohne Mitarbeiter])[
  ```sql
  SELECT a.AbtName
  FROM Abteilung a
  WHERE NOT EXISTS (
    SELECT * FROM Personal p WHERE p.AbtNr = a.AbtNr
  );
  ```
]

#warnbox(title: [Achtung bei `NOT IN` und `NULL`])[
  `WHERE AbtNr NOT IN (SELECT AbtNr FROM Personal)` liefert in der DB `Beispiel` *keine einzige Zeile*, weil einige Mitarbeiter `AbtNr = NULL` haben. Ein Vergleich mit `NULL` ist nie wahr, also fällt jede Zeile heraus. Deshalb `NOT EXISTS` verwenden oder im Subselect `WHERE AbtNr IS NOT NULL` ergänzen.
]

== Faustregel: Join oder Subselect?
#stdtable(
  columns: (auto, auto),
  header: ([Situation], [Empfehlung]),
  [Spalten aus mehreren Tabellen sollen im Ergebnis stehen], [Join],
  [Andere Tabelle wird nur als Filter gebraucht], [Subselect mit `IN` / `EXISTS`],
  [Vergleich mit einem Aggregat (z. B. Durchschnitt)], [Subselect],
  [Datensätze _ohne_ Gegenstück finden], [`NOT EXISTS` oder `LEFT JOIN … IS NULL`],
)

Viele Abfragen lassen sich mit beiden Varianten lösen. Das Ergebnis ist dann gleich, und moderne #abk("DBMS") optimieren beide meist ähnlich. Entscheidend ist dann vor allem, welche Variante besser lesbar ist.
