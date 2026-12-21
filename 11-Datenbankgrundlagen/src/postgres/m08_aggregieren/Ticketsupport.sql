-- Ein IT-Service-Desk speichert Ticket-Bearbeitungszeiten in `ticket(ticket_id, team, kategorie, dauer_min)`.

SELECT
    team,
    COUNT(*) AS anzahl_tickets,
    SUM(dauer_min) AS gesamt_minuten
FROM ticket
GROUP BY team;

-- Aufgaben:
-- 1. Wenn `COUNT(DISTINCT kategorie)` pro Team 1 ergibt, während `COUNT(*)` 40 ergibt: Was sagt das über die Spezialisierung dieses Teams aus?
-- 2. Schreibe eine Query, die pro Team und Kategorie die durchschnittliche Bearbeitungszeit berechnet und absteigend nach diesem Durchschnitt sortiert.
-- 3. Kann ein Team im Gesamtdurchschnitt schneller sein als ein anderes Team, obwohl es in *jeder einzelnen* Kategorie langsamer ist?