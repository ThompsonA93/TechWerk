-- Erstelle die Tabelle buch im Schema public.
--   Spalten: buch_id, titel, preis_euro, erscheinungsdatum, verfuegbar
--
-- Anforderungen:
-- - Wähle für jede Spalte einen passenden SQL-Datentyp.
-- - buch_id soll automatisch hochzählen und als Primärschlüssel dienen.
-- - titel und verfuegbar dürfen nicht leer (NULL) sein.
-- - preis_euro soll exakte Euro-Beträge speichern (keine Fließkommazahlen).


-- Überprüfung (Struktur & Typen):
SELECT
    column_name,
    data_type,
    numeric_precision,
    numeric_scale,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'buch'
ORDER BY ordinal_position;