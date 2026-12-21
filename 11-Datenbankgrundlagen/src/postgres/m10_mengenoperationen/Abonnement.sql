-- Ein Verlag vergleicht Empfängerlisten aus `abo_print(email)` und `abo_digital(email)`.

-- Vorgegebene Query:
SELECT email FROM abo_print
UNION
SELECT email FROM abo_digital;

-- Aufgaben:
-- 1. Was ändert sich an der Zeilenanzahl, wenn du `UNION` durch `UNION ALL` ersetzt?
-- 2. Erstelle eine Query, die alle E-Mails mit Herkunftskennzeichen (`'print'` / `'digital'`) zusammenführt.
-- 3. Warum ist `ORDER BY` in SQL bei Mengenoperationen nur ganz am Ende sinnvoll?