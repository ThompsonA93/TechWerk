-- Eine Logistikabteilung ermittelt den höchsten Monatsumsatz pro Lieferant über eine Zwischenergebnis-Tabelle.

CREATE TABLE lieferung (
    lieferung_id INTEGER PRIMARY KEY,
    lieferant VARCHAR(60) NOT NULL,
    monat VARCHAR(7) NOT NULL,
    betrag_euro NUMERIC(10, 2) NOT NULL
);

INSERT INTO lieferung (lieferung_id, lieferant, monat, betrag_euro) VALUES
    (1, 'Nordstahl', '2026-01', 1200.00),
    (2, 'Nordstahl', '2026-01', 800.00),
    (3, 'Nordstahl', '2026-02', 1500.00),
    (4, 'Alpenholz', '2026-01', 2100.00),
    (5, 'Alpenholz', '2026-02', 900.00);

-- Aufgaben:
-- 1. Verdichte zuerst im `FROM` per Subquery `(lieferant, monat)` auf `monatsumsatz`,
--    und bilde außen den `MAX(monatsumsatz)` pro `lieferant`.
-- 2. Warum brauchst du für diese Auswertung überhaupt zwei Ebenen statt eines simplen `MAX(betrag_euro)`?