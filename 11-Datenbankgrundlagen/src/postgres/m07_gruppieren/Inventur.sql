-- Ein Lagerteam prüft Seriennummern in `geraet_scan(scan_id, seriennummer, lagerort)`.

-- Query A:
SELECT seriennummer, lagerort
FROM geraet_scan
GROUP BY seriennummer, lagerort;

-- Query B:
SELECT seriennummer
FROM geraet_scan
GROUP BY seriennummer;

-- Logik-Fragen:
-- 1. Wenn Query A mehr Zeilen liefert als Query B: Welche Aussage über die Daten ist dann zwingend wahr?
-- 2. Angenommen, jede Zeile hat eine eindeutige `scan_id`. Warum wäre `GROUP BY scan_id, seriennummer` für eine Duplikat-Suche logisch unbrauchbar?
-- 3. Welche Spalten-Kombination müsstest du im `GROUP BY` weglassen, um zu prüfen, ob ein Gerät überhaupt an mehreren Orten auftaucht?