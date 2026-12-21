-- Ein Café vergleicht jeden Kuchenpreis mit dem aktuellen Durchschnittspreis aller Kuchen.

CREATE TABLE kuchen (
    kuchen_id INTEGER PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    preis_euro NUMERIC(6, 2) NOT NULL
);

INSERT INTO kuchen (kuchen_id, name, preis_euro) VALUES
    (1, 'Apfelstrudel', 4.50),
    (2, 'Kaesekuchen', 5.20),
    (3, 'Sachertorte', 6.40),
    (4, 'Mohnkuchen', 4.10);

-- Aufgaben:
-- 1. Gib `name`, `preis_euro` und als dritte Spalte `schnitt_euro` aus,
--    berechnet über eine skalare Subquery im `SELECT`.
-- 2. Ergänze eine vierte Spalte `differenz_zum_schnitt` (`preis_euro - (SELECT ...)`).
-- 3. Welche Bedingung muss eine Subquery im `SELECT` zwingend erfüllen,
--    damit PostgreSQL sie nicht mit einem Laufzeitfehler abbricht?