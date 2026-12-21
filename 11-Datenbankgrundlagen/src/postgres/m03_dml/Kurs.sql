CREATE TABLE IF NOT EXISTS public.kurs (
    kurs_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titel VARCHAR(100) NOT NULL,
    plaetze SMALLINT NOT NULL CHECK (plaetze >= 0),
    preis_euro NUMERIC(7, 2) NOT NULL CHECK (preis_euro >= 0),
    anmeldung_offen BOOLEAN NOT NULL DEFAULT TRUE
);

-- Aufgaben:
-- 1. Füge drei Kurse ein; lasse bei einem Kurs anmeldung_offen weg, damit der DEFAULT greift.
-- 2. Reduziere plaetze bei einem Kurs um 2 (z. B. plaetze - 2) und erhöhe preis_euro um 15.00.
-- 3. Schließe die Anmeldung (anmeldung_offen = FALSE) für einen Kurs mit plaetze = 0 oder einem gewählten Kurs.
-- 4. Lösche mit DELETE einen Testkurs anhand einer Bedingung (z. B. preis_euro = 0) und prüfe die Trefferzahl.
-- 5. Zeige alle offenen Kurse sortiert nach preis_euro aufsteigend an.

-- Kontrolle:
SELECT kurs_id, titel, plaetze, preis_euro, anmeldung_offen
FROM public.kurs
ORDER BY kurs_id;