-- Ein Bauhof prüft, welche Werkzeuge aktuell nicht verliehen sind.

CREATE TABLE werkzeug (
    werkzeug_id INTEGER PRIMARY KEY,
    bezeichnung VARCHAR(80) NOT NULL
);

CREATE TABLE ausleihe (
    ausleihe_id INTEGER PRIMARY KEY,
    werkzeug_id INTEGER NOT NULL REFERENCES werkzeug(werkzeug_id),
    rueckgabe_datum DATE
);

INSERT INTO werkzeug (werkzeug_id, bezeichnung) VALUES
    (1, 'Bohrhammer'),
    (2, 'Winkelschleifer'),
    (3, 'Kettensaege'),
    (4, 'Wasserwaage');

INSERT INTO ausleihe (ausleihe_id, werkzeug_id, rueckgabe_datum) VALUES
    (10, 1, NULL),
    (11, 2, '2026-11-10'),
    (12, 3, NULL);

-- Aufgaben:
-- 1. Liste alle Werkzeuge auf, die aktuell ausgeliehen sind (`rueckgabe_datum IS NULL`),
--    indem du eine Subquery mit `IN` im `WHERE` nutzt.
-- 2. Warum wäre `NOT IN (SELECT werkzeug_id FROM ausleihe)` hier semantisch falsch,
--    selbst wenn kein `NULL` in `werkzeug_id` steckt?