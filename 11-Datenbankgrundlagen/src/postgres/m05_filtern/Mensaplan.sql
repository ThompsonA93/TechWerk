-- Erstelle ein Szenario für einen Mensaplan.
--      gericht(gericht_id, name, kategorie, preis_euro, allergene, verfuegbar)

-- Aufgaben:
-- 1. Zeige alle verfügbaren Gerichte unter 9.50 Euro, die nicht 'Suppe' sind.
-- 2. Finde Gerichte ohne eingetragene Allergene, die in ('Vegan', 'Vegetarisch') liegen.
-- 3. Kurzfrage: Warum liefert WHERE kategorie = 'Vegan' OR kategorie = 'Vegetarisch' AND preis_euro < 8
--    ohne Klammern oft unerwartete Ergebnisse?