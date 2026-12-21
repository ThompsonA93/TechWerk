-- Ein Lagerleiter will Produkte anzeigen, deren Bestand über dem Schnitt ihrer eigenen Kategorie liegt.

CREATE TABLE produkt (
    produkt_id INTEGER PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    kategorie VARCHAR(40) NOT NULL,
    bestand INTEGER NOT NULL
);

INSERT INTO produkt (produkt_id, name, kategorie, bestand) VALUES
    (1, 'Schraube M6', 'Befestigung', 500),
    (2, 'Duebel 8mm', 'Befestigung', 100),
    (3, 'Pinsel 40mm', 'Maler', 40),
    (4, 'Farbrolle', 'Maler', 120);

-- Fehlerhafte Query:
SELECT p.name, p.kategorie, p.bestand
FROM produkt AS p
WHERE p.bestand > (
    SELECT AVG(bestand)
    FROM produkt
    WHERE kategorie = 'Befestigung'
);

-- Aufgaben:
-- 1. Was ist hier logisch falsch – die Query läuft durch, aber die Aussage stimmt nicht?
-- 2. Wandle die innere Query in eine korrelierte Subquery um, sodass jede Kategorie ihren eigenen Schnitt liefert.
-- 3. Wann ist eine korrelierte Subquery im `WHERE` bei großen Tabellen ein Risiko für die Ausführungszeit?