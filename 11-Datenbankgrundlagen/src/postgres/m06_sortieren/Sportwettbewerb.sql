-- Erstelle ein Szenario für einen Sportwettbewerb.
--     teilnehmer(startnummer, name, altersklasse, zielzeit_sekunden)

-- Aufgaben:
-- 1. Erstelle die Rangliste: schnellste Zielzeit zuerst, fehlende Zielzeiten (NULL) ganz am Ende.
-- 2. Zeige alle Teilnehmer, bei denen noch keine Zielzeit vorliegt, ganz oben –
--    danach sortiert nach Startnummer.
-- 3. Kurzfrage: Wo landen NULL-Werte in PostgreSQL standardmäßig bei ORDER BY ... ASC
--    und bei ORDER BY ... DESC?