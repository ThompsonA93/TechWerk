-- Eine Apotheke verbindet `medikament(pzn, name)` mit `charge(charge_id, pzn, ablaufdatum)` und erwartet eine Liste aller Medikamente.

-- Vorgegebene Query:
SELECT
    m.pzn,
    m.name,
    c.ablaufdatum
FROM medikament AS m
INNER JOIN charge AS c ON m.pzn = c.pzn;

-- Aufgaben:
-- 1. Warum taucht dieselbe `pzn` mehrfach auf, obwohl `medikament.pzn` ein Primärschlüssel ist?
-- 2. Schreibe eine Query, die pro `pzn` genau eine Zeile mit dem frühesten Ablaufdatum (`MIN(c.ablaufdatum)`) liefert.
-- 3. Welchen Fehler macht ein Reporting-Skript, wenn es nach diesem Join direkt `COUNT(m.pzn)` als „Anzahl unterschiedlicher Medikamente“ ausgibt?