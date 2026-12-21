-- Erstelle die Tabelle "projekt" für Projekte.
--
-- Erwartete Spalten:
--   projekt_id -> eindeutige ID (Primärschlüssel, automatisch hochzählend)
--   name       -> Projektbezeichnung (Pflichtfeld, Text)
--   budget_euro -> Betrag in Euro (optional / darf NULL sein; kein Floating-Point-Typ)
--   startdatum -> Datum ohne Uhrzeit (Pflichtfeld)


-- Überprüfe die Struktur mit dieser Query:
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'projekt'
ORDER BY ordinal_position;