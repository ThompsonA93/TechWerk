-- Ein Gewächshaus sammelt Temperaturmessungen in `messung(messung_id, station, wert_c)`.

-- Vorgegebene Query:
SELECT
    station,
    COUNT(*) AS gesamt_zeilen,
    COUNT(wert_c) AS gueltige_werte,
    AVG(wert_c) AS durchschnitt_c
FROM messung
GROUP BY station;

-- Aufgaben:
-- 1. Warum rechnet `AVG(wert_c)` fehlende Messwerte (NULL) nicht als 0 mit? Welche Folge hätte es für die Auswertung, wenn sie als 0 gezählt würden?
-- 2. Schreibe eine Query, die nur Stationen anzeigt, bei denen mindestens ein Messwert fehlt (`wert_c IS NULL`).
-- 3. Berechne für jede Station die Differenz zwischen höchstem und niedrigstem gemessenen Wert (`spannweite_c`).