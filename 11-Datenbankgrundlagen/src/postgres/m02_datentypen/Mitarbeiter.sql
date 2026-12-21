-- Aufgabe: Erstelle die Tabelle mitarbeiter im Schema public.
-- Spalten: mitarbeiter_id, vorname, eintrittsdatum, wochenstunden, aktiv
--
-- Anforderungen:
-- - Wähle für jede Spalte einen passenden SQL-Datentyp.
-- - mitarbeiter_id soll automatisch hochzählen und als Primärschlüssel dienen.
-- - vorname, eintrittsdatum und aktiv dürfen nicht leer (NULL) sein.
-- - wochenstunden soll auch halbe/Viertelstunden exakt abbilden können (keine Fließkommazahlen).

-- Überprüfung (Struktur & Typen):
SELECT
    column_name,
    data_type,
    numeric_precision,
    numeric_scale,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'mitarbeiter'
ORDER BY ordinal_position;