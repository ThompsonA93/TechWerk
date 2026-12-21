-- Ein Parkhaus protokolliert Einfahrten über `einfahrt(ticket_id, kennzeichen, ebene, einfahrt_am)`.

-- Query A:
SELECT ebene
FROM einfahrt
GROUP BY ebene;

-- Query B:
SELECT DISTINCT ebene
FROM einfahrt;

-- Logik-Fragen:
-- 1. Warum liefern Query A und Query B hier dieselbe Zeilenmenge, obwohl sie zwei unterschiedliche Konzepte nutzen?
-- 2. In welchem Fall würde ein GROUP BY (kennzeichen, ebene) eine andere Zeilenzahl erzeugen als GROUP BY kennzeichen?
-- 3. Was passiert gedanklich mit einer Zeile, deren `ebene` NULL ist – bildet sie eine eigene Gruppe oder fällt sie raus?