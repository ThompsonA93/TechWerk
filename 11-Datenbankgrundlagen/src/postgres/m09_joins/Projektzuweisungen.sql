-- Ein IT-Team führt Vorgesetzten-Beziehungen in `mitarbeiter(mitarbeiter_id, name, manager_id)` und Zuordnungen in `zuweisung(mitarbeiter_id, projekt_id)`.

-- Vorgegebene Query:
SELECT
    m.name AS mitarbeiter,
    v.name AS manager
FROM mitarbeiter AS m
LEFT JOIN mitarbeiter AS v ON m.manager_id = v.mitarbeiter_id;

-- Aufgaben:
-- 1. Warum sind Tabellen-Aliase (`AS m`, `AS v`) bei diesem Join nicht nur Stilfrage, sondern syntaktisch Pflicht?
-- 2. Erweitere die Query um einen `LEFT JOIN` auf `zuweisung`, sodass pro Mitarbeiter zusätzlich die Anzahl der Projekte (`COUNT(z.projekt_id)`) sichtbar wird.
-- 3. Welche Zeile fällt bei einem `INNER JOIN` auf `m.manager_id = v.mitarbeiter_id` automatisch heraus – und warum ist das in einem Organigramm oft ein Bug?