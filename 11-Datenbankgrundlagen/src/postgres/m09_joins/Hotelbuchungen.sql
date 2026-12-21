-- Ein Hotel verknüpft `zimmer(zimmer_id, nummer)` und `buchung(buchung_id, zimmer_id, gast)` ohne saubere Gleichheit.

-- Vorgegebene Query:
SELECT
    z.nummer,
    b.gast
FROM zimmer AS z
INNER JOIN buchung AS b ON z.zimmer_id > 0;

-- Aufgaben:
-- 1. Warum explodiert hier die Zeilenanzahl Richtung `COUNT(zimmer) * COUNT(buchung)`, statt nur echte Belegungen zu zeigen?
-- 2. Korrigiere die `ON`-Bedingung, sodass nur reale Zimmer-Buchungs-Paare entstehen.
-- 3. Wann ist ein `CROSS JOIN` (bzw. eine Nicht-Gleichheits-Bedingung) ausnahmsweise sinnvoll – und warum ist das in einem `INNER JOIN` meist ein Tippfehler?