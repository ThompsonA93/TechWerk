-- Erstelle die Tabelle "kunde" für Kundinnen und Kunden.
--
-- Erwartete Spalten:
--   kunde_id -> eindeutige ID (Primärschlüssel, automatisch hochzählend)
--   vorname  -> Text (Pflichtfeld)
--   nachname -> Text (Pflichtfeld)
--   email    -> Text (Pflichtfeld, eindeutig)

-- Überprüfe die Struktur mit dieser Query:
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'kunde'
ORDER BY ordinal_position;