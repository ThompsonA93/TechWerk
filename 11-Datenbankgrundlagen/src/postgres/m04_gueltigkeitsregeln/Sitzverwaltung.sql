CREATE TABLE sitz (
    sitz_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    reihe VARCHAR(3) NOT NULL,
    sitznummer INTEGER NOT NULL,
    preis_euro NUMERIC(8, 2) NOT NULL
);

INSERT INTO sitz (reihe, sitznummer, preis_euro)
VALUES
    ('A', 1, 25.00),
    ('A', 2, 25.00),
    ('B', 0, 18.00);

-- Aufgaben:
-- 1. Füge per ALTER TABLE einen benannten CHECK für preis_euro >= 0 hinzu.
-- 2. Versuche, per ALTER TABLE den CHECK sitz_sitznummer_positiv (sitznummer > 0)
--    hinzuzufügen. Warum schlägt das fehl?
-- 3. Korrigiere Zeile B/0 per UPDATE (oder lösche sie per DELETE) und wiederhole
--    das Hinzufügen des Constraints.
-- 4. Teste anschließend einen INSERT mit sitznummer = 0.