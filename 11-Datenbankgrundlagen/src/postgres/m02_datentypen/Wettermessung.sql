-- Beispiel: Messwerte einer Wetterstation
-- Diskutiert zuerst, welcher Zahl-Datentyp zu den einzelnen Werten passt:
--   messung_id als INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY
--   regen_mm als NUMERIC(6, 1)
--   temperatur_c als REAL
--   messungen_seit_start als BIGINT
--   windstaerke_kmh als DOUBLE PRECISION
--
-- Hinweis: Die beiden Fließkomma-Typen bei Temperatur und Windstärke sind hier
-- bewusst unterschiedlich gewählt, um Genauigkeit und Speicherbedarf zu vergleichen.

CREATE TABLE wettermessung (
    messung_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    regen_mm NUMERIC(6, 1),
    temperatur_c REAL,
    messungen_seit_start BIGINT NOT NULL DEFAULT 0,
    windstaerke_kmh DOUBLE PRECISION
);

/**
Diskussionsfragen:
- Warum unterscheiden sich NUMERIC, REAL und DOUBLE PRECISION bei Rundung,
  Speicherbedarf und Wertebereich?
- Wann ist eine exakte Dezimalzahl (z. B. regen_mm für Grenzwerte/Abrechnung)
  wichtig, und wann reicht ein Näherungswert (z. B. Sensor-Rohdaten)?
- Was passiert bei NUMERIC(6, 1), wenn ein Sensor 100000.0 mm meldet?

Referenz: https://www.postgresql.org/docs/current/datatype-numeric.html

Überprüfung der Spalten:
    SELECT
        column_name,
        data_type,
        numeric_precision,
        numeric_scale,
        is_nullable
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'wettermessung'
    ORDER BY ordinal_position;
**/