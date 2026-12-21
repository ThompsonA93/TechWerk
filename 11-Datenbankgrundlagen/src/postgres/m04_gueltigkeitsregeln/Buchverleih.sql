CREATE TABLE autor (
    autor_id INTEGER PRIMARY KEY,
    name VARCHAR(120) NOT NULL
);

CREATE TABLE leser (
    leser_id INTEGER PRIMARY KEY,
    name VARCHAR(120) NOT NULL
);

CREATE TABLE buch (
    buch_id INTEGER PRIMARY KEY,
    titel VARCHAR(200) NOT NULL,
    autor_id INTEGER NOT NULL REFERENCES autor(autor_id)
);

CREATE TABLE ausleihe (
    ausleihe_id INTEGER PRIMARY KEY,
    buch_id INTEGER NOT NULL REFERENCES buch(buch_id),
    leser_id INTEGER NOT NULL REFERENCES leser(leser_id),
    ausleihdatum DATE NOT NULL
);

-- Aufgaben:
-- 1. Lege je 2 Autoren, 2 Leser und 2 Bücher an sowie 1 Ausleihe.
-- 2. Versuche, eine Ausleihe mit einer nicht existierenden buch_id anzulegen.
--    Was blockiert den Vorgang?
-- 3. Versuche, einen Autor zu löschen, zu dem noch ein Buch existiert.
-- 4. Kurze Reflexion: Warum ist es gut, dass die Datenbank das Löschen
--    standardmäßig verhindert? (Stichwort: verwaiste Verweise)