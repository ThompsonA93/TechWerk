CREATE TABLE IF NOT EXISTS public.pflanze (
    pflanze_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    giessintervall_tage SMALLINT NOT NULL CHECK (giessintervall_tage > 0),
    standort VARCHAR(60) NOT NULL,
    gesund BOOLEAN NOT NULL DEFAULT TRUE
);

-- Aufgaben:
-- 1. Füge drei Pflanzen mit unterschiedlichen Gießintervallen ein.
-- 2. Aktualisiere in EINEM UPDATE sowohl standort als auch giessintervall_tage einer Pflanze.
-- 3. Markiere eine Pflanze als nicht gesund (gesund = FALSE) und dokumentiere im Kommentar, warum.
-- 4. Teste einmal bewusst ein ungültiges INSERT (z. B. giessintervall_tage = 0) – notiere die Fehlermeldung.
-- 5. Lösche einen Datensatz per DELETE und zeige danach alle gesunden Pflanzen an.

-- Kontrolle:
SELECT pflanze_id, name, giessintervall_tage, standort, gesund
FROM public.pflanze
ORDER BY pflanze_id;