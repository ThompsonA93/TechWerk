-- Eine Volkshochschule verwaltet Anmeldungen in `anmeldung(anmeldung_id, kurs_id, status, gebuehr_euro)`.

-- Vorgegebene Query:
SELECT
    kurs_id,
    COUNT(*) AS anzahl_teilnehmer
FROM anmeldung
WHERE COUNT(*) >= 5
GROUP BY kurs_id;

-- Aufgaben:
-- 1. Warum bricht diese Query ab? Erkläre in einem Satz, in welcher Reihenfolge `WHERE`, `GROUP BY` und `HAVING` auf die Daten wirken.
-- 2. Korrigiere die Query so, dass nur Kurse mit mindestens 5 Anmeldungen ausgegeben werden, die den Status `'bestaetigt'` haben.
-- 3. Erweitere die korrigierte Query so, dass nur Kurse erscheinen, deren Summe der bestätigten Gebühren mindestens 500.00 Euro beträgt.