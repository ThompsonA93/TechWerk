-- Ein Shop-Team generiert Testkunden und dazu passende Bestellungen in einem einzigen SQL-Lauf.

CREATE TABLE test_kunde (
    kunde_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE test_bestellung (
    bestellung_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    kunde_id INTEGER NOT NULL REFERENCES test_kunde(kunde_id),
    betrag_euro NUMERIC(8, 2) NOT NULL
);

-- Vorgegebene writable CTE:
WITH neue_kunden AS (
    INSERT INTO test_kunde (email)
    SELECT 'user' || i || '@example.test'
    FROM generate_series(1, 2000) AS s(i)
    RETURNING kunde_id, email
)
INSERT INTO test_bestellung (kunde_id, betrag_euro)
SELECT
    k.kunde_id,
    round((15 + ((k.kunde_id % 80) * 1.25))::numeric, 2)
FROM neue_kunden AS k
CROSS JOIN generate_series(1, 2) AS auftrag_nr;

-- Aufgaben:
-- 1. Wie viele Zeilen landen in `test_bestellung` – und warum brauchst du hier keine geratenen `kunde_id`-Werte?
-- 2. Welche Reihenfolge- oder Seiteneffekt-Falle entsteht, wenn eine zweite CTE dieselbe Tabelle modifiziert wie die erste?
-- 3. Ergänze einen `ON CONFLICT DO NOTHING` in `neue_kunden` und prüfe, was mit `RETURNING` bei Konflikten passiert.