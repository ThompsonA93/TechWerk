-- Eine Firma löst Baumstrukturen in `abteilung(abteilung_id, name, parent_id)` ohne feste Join-Tiefe auf.

CREATE TABLE abteilung (
    abteilung_id INTEGER PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    parent_id INTEGER REFERENCES abteilung(abteilung_id)
);

INSERT INTO abteilung (abteilung_id, name, parent_id) VALUES
    (1, 'Geschaeftsfuehrung', NULL),
    (2, 'IT', 1),
    (3, 'Plattform', 2),
    (4, 'DBA', 3),
    (5, 'Vertrieb', 1);

-- Vorgegebene rekursive CTE:
WITH RECURSIVE baum AS (
    SELECT abteilung_id, name, parent_id, 0 AS tiefe, name::text AS pfad
    FROM abteilung
    WHERE parent_id IS NULL

    UNION ALL

    SELECT a.abteilung_id, a.name, a.parent_id, b.tiefe + 1, b.pfad || ' -> ' || a.name
    FROM abteilung AS a
    JOIN baum AS b ON a.parent_id = b.abteilung_id
)
SELECT abteilung_id, tiefe, pfad
FROM baum
ORDER BY pfad;

-- Aufgaben:
-- 1. Welche Rolle spielt `UNION ALL` (statt `UNION`) für Terminierung und Leistung bei Hierarchien?
-- 2. Was passiert bei einem Zyklus in `parent_id` (z. B. `1 -> 4 -> 1`) – und wie fängt man ihn ab?
-- 3. Filtere die Ausgabe auf Teilbäume unterhalb von `'IT'` (`abteilung_id = 2`).