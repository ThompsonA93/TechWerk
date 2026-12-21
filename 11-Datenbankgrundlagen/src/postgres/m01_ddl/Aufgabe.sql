-- Erstelle die Tabelle "aufgabe" für eine To-do-Liste.
--
-- Erwartete Spalten & Ideen:
--   aufgabe_id        -> eindeutige ID (Primärschlüssel, automatisch hochzählend)
--   titel             -> Kurzbeschreibung der Aufgabe (Pflichtfeld, Text)
--   erledigt          -> Wahrheitswert (Standard: FALSE, Pflichtfeld)
--   faelligkeitsdatum -> Datum ohne Uhrzeit (optional / darf NULL sein)



-- Überprüfe die Struktur mit dieser Query
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'aufgabe'
ORDER BY ordinal_position;
