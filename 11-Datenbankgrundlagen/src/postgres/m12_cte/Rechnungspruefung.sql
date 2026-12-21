-- Ein Energieversorger vergleicht Monatsverbräuche mit dem eigenen Jahresmittelwert.

CREATE TABLE verbrauch (
    verbrauch_id INTEGER PRIMARY KEY,
    zaehler_id INTEGER NOT NULL,
    monat DATE NOT NULL,
    kwh NUMERIC(10, 2) NOT NULL
);

INSERT INTO verbrauch (verbrauch_id, zaehler_id, monat, kwh) VALUES
    (1, 101, '2026-01-01', 420),
    (2, 101, '2026-02-01', 390),
    (3, 101, '2026-03-01', 610),
    (4, 102, '2026-01-01', 200),
    (5, 102, '2026-02-01', 220);

-- Vorgegebene CTE:
WITH zähler_schnitt AS (
    SELECT
        zaehler_id,
        AVG(kwh) AS avg_kwh
    FROM verbrauch
    GROUP BY zaehler_id
)
SELECT
    v.zaehler_id,
    v.monat,
    v.kwh,
    z.avg_kwh
FROM verbrauch AS v
JOIN zähler_schnitt AS z ON v.zaehler_id = z.zaehler_id
WHERE v.kwh > z.avg_kwh;

-- Aufgaben:
-- 1. Warum ist eine CTE hier oft pflegeleichter als dieselbe Logik als Subquery in `JOIN` und `WHERE`?
-- 2. Erweitere das `WITH`-Block-Konzept um eine zweite CTE `ausreisser`, die nur Zeilen mit `v.kwh > z.avg_kwh * 1.25` ausgibt.
-- 3. Wann ist eine CTE *kein* Ersatz für eine View oder temporäre Tabelle?