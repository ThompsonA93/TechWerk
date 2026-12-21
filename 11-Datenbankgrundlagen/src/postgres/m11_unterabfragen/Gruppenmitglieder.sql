-- Ein Sportverein möchte Mitglieder finden, die noch keinen Kurs gebucht haben.

CREATE TABLE mitglied (
    mitglied_id INTEGER PRIMARY KEY,
    name VARCHAR(80) NOT NULL
);

CREATE TABLE buchung (
    buchung_id INTEGER PRIMARY KEY,
    mitglied_id INTEGER
);

INSERT INTO mitglied (mitglied_id, name) VALUES
    (1, 'Lea'),
    (2, 'Tom'),
    (3, 'Nina');

INSERT INTO buchung (buchung_id, mitglied_id) VALUES
    (100, 1),
    (101, NULL);

-- Fehlerhafte Query:
SELECT name
FROM mitglied
WHERE mitglied_id NOT IN (
    SELECT mitglied_id FROM buchung
);

-- Aufgaben:
-- 1. Warum liefert diese Query genau 0 Zeilen, obwohl `Tom` und `Nina` nicht gebucht haben?
-- 2. Behebe den Fehler mit `NOT EXISTS` (oder filtere `NULL` sauber heraus) und erkläre den Unterschied.