-- Eine Bäckerei erfasst Verkaufspositionen in `position(pos_id, bon_id, produkt, menge, einzelpreis_euro)`.

-- Vorgegebene Query:
SELECT
    produkt,
    COUNT(*) AS anzahl_zeilen,
    SUM(menge) AS stueck_gesamt
FROM position
GROUP BY produkt;

-- Aufgaben:
-- 1. Warum unterscheiden sich `COUNT(*)` und `SUM(menge)` fast immer? Beschreibe einen Fall, in dem beide Werte exakt gleich sind.
-- 2. Erweitere die Query so, dass zusätzlich der Gesamtumsatz pro Produkt (`umsatz_euro`) sowie der höchste Einzelpreis ausgegeben werden.
-- 3. Was passiert bei `AVG(einzelpreis_euro)` pro Produkt, wenn derselbe Artikel einmal mit Menge 10 und einmal mit Menge 1 verkauft wurde – bildet das den echten gewichteten Durchschnittspreis ab?