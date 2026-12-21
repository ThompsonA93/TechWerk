-- Eine Fahrschule ermittelt pro Prüfer die jeweils höchste Punktzahl einer Prüfung.

CREATE TABLE pruefung (
    pruefung_id INTEGER PRIMARY KEY,
    pruefer VARCHAR(60) NOT NULL,
    kandidat VARCHAR(60) NOT NULL,
    punkte INTEGER NOT NULL
);

INSERT INTO pruefung (pruefung_id, pruefer, kandidat, punkte) VALUES
    (1, 'Weber', 'Anna', 92),
    (2, 'Weber', 'Ben', 92),
    (3, 'Weber', 'Carla', 78),
    (4, 'Kovac', 'David', 85),
    (5, 'Kovac', 'Eva', 96);

-- Aufgaben:
-- 1. Gib alle Prüfungen aus, deren `punkte` gleich dem Maximum
--    desselben Prüfers (`p_aussen.pruefer`) sind.
-- 2. Warum liefert diese Query bei `Weber` zwei Zeilen (`Anna` und `Ben`) –
--    und was wäre der Unterschied zu einem `GROUP BY pruefer` mit `MAX(punkte)`?