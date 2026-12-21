CREATE TABLE IF NOT EXISTS public.film (
    film_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titel VARCHAR(120) NOT NULL,
    erscheinungsjahr SMALLINT NOT NULL CHECK (erscheinungsjahr BETWEEN 1888 AND 2100),
    bewertung NUMERIC(3, 1) CHECK (bewertung BETWEEN 0.0 AND 10.0),
    verfuegbar BOOLEAN NOT NULL DEFAULT TRUE
);

-- Aufgaben:
-- 1. Füge drei Filme in EINEM INSERT-Statement ein (nutze bei einem Film bewusst NULL für bewertung).
-- 2. Ändere mit UPDATE nur die bewertung eines Films und lass dir mit RETURNING id, titel, bewertung ausgeben.
-- 3. Setze verfuegbar für genau einen Film auf FALSE (filtere über die film_id, nicht über den Titel).
-- 4. Lösche mit DELETE einen Film anhand seiner film_id und gib den gelöschten Datensatz mit RETURNING aus.
-- 5. Zeige mit SELECT titel, erscheinungsjahr, bewertung von allen verfügbaren Filmen an.

-- Kontrolle:
SELECT film_id, titel, erscheinungsjahr, bewertung, verfuegbar
FROM public.film
ORDER BY film_id;