-- Ein CRM-Export sammelt Rückmeldungen in `kontakt(kontakt_id, land, kanal, sprache)`.

-- Query A:
SELECT land, sprache
FROM kontakt
GROUP BY land, sprache;

-- Query B:
SELECT land, kanal, sprache
FROM kontakt
GROUP BY land, kanal, sprache;

-- Logik-Fragen:
-- 1. Wenn Query A und Query B dieselbe Anzahl Zeilen liefern, folgt daraus zwingend, dass `kanal` funktional von `(land, sprache)` abhängt? Begründe mit einem Gegenbeispiel.
-- 2. Welche Teilmenge der Spalten aus Query B ist minimal, um alle beobachteten Kombinationen aus `land` und `sprache` abzubilden?
-- 3. Warum ist `GROUP BY` ohne Aggregate oft ein Warnsignal für fehlende Referenztabellen (z. B. eine eigene Tabelle für gültige Kombinationen)?