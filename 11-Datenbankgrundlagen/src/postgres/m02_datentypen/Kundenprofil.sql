-- Beispiel: Kundenprofile eines Onlineshops
-- Diskutiert, warum hier unterschiedliche Text-Datentypen verwendet werden:
--   benutzername als VARCHAR(30)
--   land_code als CHAR(2)
--   notiz als TEXT

CREATE TABLE kundenprofil (
    kunden_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    benutzername VARCHAR(30) NOT NULL,
    land_code CHAR(2) NOT NULL,
    notiz TEXT
);

/**
Diskussionsfragen:
- VARCHAR(30) begrenzt die Länge auf 30 Zeichen. Welches Verhalten erwartet ihr
  bei einem INSERT mit 31 Zeichen (und warum ist stilles Abschneiden riskant)?
- CHAR(2) ist für feste Längen gedacht. Welche Probleme können Leerzeichen-Auffüllung
  und Vergleiche bei Ländercodes (z. B. 'AT', 'DE') im Alltag auslösen?
- TEXT hat keine festgelegte Maximallänge. Wann ist das für Freitext praktisch,
  und wo sollte man stattdessen lieber ein eigenes Feld/eine Tabelle einplanen?
- In PostgreSQL gibt es meist keinen relevanten Geschwindigkeitsvorteil von
  VARCHAR(n) gegenüber TEXT. Wann lohnt sich VARCHAR(n) trotzdem als DDL-Entscheidung?

Referenz: https://www.postgresql.org/docs/current/datatype-character.html

Überprüfung der Spalten:
    SELECT
        column_name,
        data_type,
        character_maximum_length,
        is_nullable
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'kundenprofil'
    ORDER BY ordinal_position;
**/