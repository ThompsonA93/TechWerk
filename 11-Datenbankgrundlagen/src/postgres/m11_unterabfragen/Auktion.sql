-- Ein Auktionshaus vergleicht Gebote mit anderen Geboten derselben Kategorie.

CREATE TABLE gebot (
    gebot_id INTEGER PRIMARY KEY,
    kategorie VARCHAR(40) NOT NULL,
    betrag_euro NUMERIC(8, 2) NOT NULL
);

INSERT INTO gebot (gebot_id, kategorie, betrag_euro) VALUES
    (1, 'Uhren', 400.00),
    (2, 'Uhren', 950.00),
    (3, 'Kunst', 700.00),
    (4, 'Kunst', 1200.00);

-- Aufgaben:
-- 1. Finde alle Gebote, die höher sind als **alle** Gebote der Kategorie `'Uhren'` (`> ALL (...)`).
-- 2. Formuliere `x = ANY (SELECT ...)` in deinen eigenen Worten um.
-- 3. Welchen Sonderfall löst `> ALL (SELECT betrag_euro FROM gebot WHERE FALSE)` aus (leere Teilmenge)?