-- Ein Dienstplan speichert Einsätze in `schicht(schicht_id, datum, team, rolle)`.

-- Query A:
SELECT datum, team, rolle
FROM schicht
GROUP BY datum, team, rolle;

-- Query B (absichtlich fehlerhaft):
SELECT datum, team, rolle
FROM schicht
GROUP BY datum, team;

-- Logik-Fragen:
-- 1. Warum lehnt PostgreSQL Query B ab, obwohl `rolle` in der Tabelle existiert?
-- 2. Formuliere die Invariante von Query A in eigenen Worten: Was genau repräsentiert eine Ausgabegruppe?
-- 3. Wenn du eine neue Spalte `schichtleiter` in den `SELECT` aufnimmst, ohne `GROUP BY` anzupassen: 
--      Welche Zusatzannahme über die Daten müsste gelten, damit das logisch überhaupt Sinn ergäbe?