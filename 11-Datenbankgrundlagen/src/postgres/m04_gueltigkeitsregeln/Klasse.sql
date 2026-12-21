CREATE TABLE klasse (
    klasse_id INTEGER PRIMARY KEY,
    titel VARCHAR(100) NOT NULL,
    plaetze INTEGER NOT NULL,
    preis_euro NUMERIC(8, 2) NOT NULL,
    mindestalter INTEGER NOT NULL,
    anmeldung_offen BOOLEAN NOT NULL DEFAULT TRUE,

    CONSTRAINT klasse_plaetze_min_1 CHECK (plaetze >= 1),
    CONSTRAINT klasse_preis_nicht_negativ CHECK (preis_euro >= 0),
    CONSTRAINT klasse_alter_bereich CHECK (mindestalter BETWEEN 0 AND 120)
);

-- Aufgaben:
-- 1. Prüfe das CREATE TABLE: Welche Spalte hat einen Standardwert (DEFAULT)?
-- 2. Füge eine gültige Klasse ein (ohne anmeldung_offen anzugeben).
-- 3. Teste je einen INSERT mit plaetze = 0 und mit preis_euro = -5.00.
--    Notiere die Fehlermeldung und den Namen des ausgelösten Constraints.
-- 4. Bonus: Ergänze eine Regel, damit titel nicht leer ist (z. B. CHECK (length(trim(titel)) > 0)).