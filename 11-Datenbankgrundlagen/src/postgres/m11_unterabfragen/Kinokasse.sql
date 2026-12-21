-- Ein Kinobetreiber sucht alle Filme, die teurer sind als der Durchschnittspreis.

CREATE TABLE film (
    film_id INTEGER PRIMARY KEY,
    titel VARCHAR(100) NOT NULL,
    ticket_euro NUMERIC(6, 2) NOT NULL
);

INSERT INTO film (film_id, titel, ticket_euro) VALUES
    (1, 'Nebel ueber dem See', 11.50),
    (2, 'Nachtzug', 14.00),
    (3, 'Glasstadt', 12.00);

-- Fehlerhafte Query:
SELECT titel, ticket_euro
FROM film
WHERE ticket_euro > (
    SELECT ticket_euro FROM film
);

-- Aufgaben:
-- 1. Welchen Fehler wirft PostgreSQL und warum?
-- 2. Repariere die Subquery.