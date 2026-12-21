-- Ein Online-Shop verknüpft `kunde(kunde_id, land)`, `bestellung(bestellung_id, kunde_id, summe_euro)` und `bestellposition(pos_id, bestellung_id, menge)`.

-- Vorgegebene Query:
SELECT
    k.kunde_id,
    SUM(b.summe_euro) AS umsatz_vermutet,
    SUM(p.menge) AS stueck_gesamt
FROM kunde AS k
LEFT JOIN bestellung AS b ON k.kunde_id = b.kunde_id
LEFT JOIN bestellposition AS p ON b.bestellung_id = p.bestellung_id
GROUP BY k.kunde_id;

-- Aufgaben:
-- 1. Erkläre den Fan-out-Effekt: Warum wird `b.summe_euro` verfälscht, wenn eine Bestellung 3 Positionen hat?
-- 2. Korrigiere die Auswertung so, dass pro Kunde sauber die Anzahl der Bestellungen (`COUNT(DISTINCT b.bestellung_id)`) und die Gesamtzahl der Positionen (`SUM(p.menge)`) ausgegeben werden.
-- 3. Wann ist ein `INNER JOIN` vor `GROUP BY` logisch zwingend, wenn du „nur Kunden mit mindestens einer Bestellung“ zählen willst?