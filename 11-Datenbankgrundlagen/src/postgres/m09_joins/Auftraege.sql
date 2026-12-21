-- Eine Kfz-Werkstatt prüft in `kunde(kunde_id, name)` und `auftrag(auftrag_id, kunde_id, status)`, welche Kunden noch keinen Auftrag haben.

-- Vorgegebene Query:
SELECT
    k.kunde_id,
    k.name,
    a.auftrag_id,
    a.status
FROM kunde AS k
LEFT JOIN auftrag AS a ON k.kunde_id = a.kunde_id;

-- Aufgaben:
-- 1. Woran erkennst du im Ergebnis eines `LEFT JOIN` eindeutig, dass ein Kunde noch keinen Auftrag hat – und warum wäre eine Prüfung auf `a.status IS NULL` trügerisch, falls `status` selbst `NULL` erlauben würde?
-- 2. Schreibe eine Query, die ausschließlich Kunden ohne jeden Auftrag zurückgibt.
-- 3. Vergleiche `WHERE a.status = 'offen'` mit `LEFT JOIN ... ON k.kunde_id = a.kunde_id AND a.status = 'offen'`. Welcher Ausdruck wirft Neukunden ohne Aufträge komplett aus dem Ergebnis – und warum?