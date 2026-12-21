-- Ein Shop bestimmt Zielgruppen über `kunden_vip(email)` und `kunden_retoure_auffaellig(email)`.

-- Vorgegebene Query:
SELECT email FROM kunden_vip
INTERSECT
SELECT email FROM kunden_retoure_auffaellig;

-- Aufgaben:
-- 1. Finde alle VIP-Kunden, die **nicht** retourenauffällig sind (`EXCEPT`).
-- 2. Warum scheitert `SELECT email, name FROM kunden_vip EXCEPT SELECT email FROM kunden_retoure_auffaellig`?
-- 3. Welche Mengenoperation entspricht gedanklich einem `LEFT JOIN ... WHERE rechts IS NULL` – und wo bleibt der Unterschied bei Duplikaten?