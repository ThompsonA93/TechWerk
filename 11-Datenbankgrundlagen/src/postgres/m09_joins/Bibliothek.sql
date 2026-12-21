-- Eine Bibliothek verknüpft Ausleihen in `ausleihe(ausleihe_id, mitglied_id, buch_id, ausleihdatum)` mit `mitglied(mitglied_id, name)` und `buch(buch_id, titel)`.

-- Vorgegebene Query:
SELECT
    m.name,
    b.titel,
    a.ausleihdatum
FROM ausleihe AS a
INNER JOIN mitglied AS m ON a.mitglied_id = m.mitglied_id
INNER JOIN buch AS b ON a.buch_id = b.buch_id;

-- Aufgaben:
-- 1. Angenommen, `mitglied` hat 50 Zeilen und `ausleihe` hat 120 Zeilen: Warum kann das Ergebnis des `INNER JOIN` sowohl kleiner als 50 als auch größer als 120 sein?
-- 2. Ergänze einen Filter, sodass nur Ausleihen ab dem Datum `'2026-01-01'` erscheinen, sortiert nach `ausleihdatum` absteigend.
-- 3. Was passiert, wenn du in der `ON`-Bedingung versehentlich `a.mitglied_id = b.buch_id` schreibst – meldet PostgreSQL einen Fehler oder liefert es nur Unsinn?