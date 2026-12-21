-- Ein IoT-Team erzeugt synthetische Messreihen für Load- und Lab-Tests ohne manuelle `VALUES`-Listen.

CREATE TABLE messreihe (
    messung_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sensor_code VARCHAR(20) NOT NULL,
    gemessen_am TIMESTAMP NOT NULL,
    wert NUMERIC(6, 2) NOT NULL
);

-- Vorgegebene CTE-Schreibabfrage (5.000 Zeilen):
WITH rohdaten AS (
    SELECT
        'SENS-' || lpad(((i % 50) + 1)::text, 3, '0') AS sensor_code,
        TIMESTAMP '2026-01-01 00:00:00' + (i || ' minutes')::interval AS gemessen_am,
        round((18.0 + ((i % 15) * 0.4))::numeric, 2) AS wert
    FROM generate_series(0, 4999) AS s(i)
)
INSERT INTO messreihe (sensor_code, gemessen_am, wert)
SELECT sensor_code, gemessen_am, wert
FROM rohdaten;

-- Aufgaben:
-- 1. Passe die CTE so an, dass 25.000 Zeilen entstehen und `sensor_code` deterministisch über 200 Sensoren verteilt ist.
-- 2. Warum ist `WITH ... INSERT INTO` für Testdaten oft besser als 25.000 einzelne `INSERT`-Statements?
-- 3. Erweitere die CTE um eine zweite Stufe `gefiltert`, die nur Werktags-Zeitstempel (`EXTRACT(ISODOW FROM gemessen_am) <= 5`) einfügt.