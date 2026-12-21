-- Eine Tierarztpraxis prüft, welche Tiere bereits einen Impfeintrag haben.

CREATE TABLE tier (
    tier_id INTEGER PRIMARY KEY,
    name VARCHAR(60) NOT NULL,
    art VARCHAR(30) NOT NULL
);

CREATE TABLE impfung (
    impfung_id INTEGER PRIMARY KEY,
    tier_id INTEGER,
    impfstoff VARCHAR(60) NOT NULL
);

INSERT INTO tier (tier_id, name, art) VALUES
    (1, 'Bello', 'Hund'),
    (2, 'Mimi', 'Katze'),
    (3, 'Rex', 'Hund');

INSERT INTO impfung (impfung_id, tier_id, impfstoff) VALUES
    (10, 1, 'Tollwut'),
    (11, NULL, 'Unbekannt');

-- Aufgaben:
-- 1. Finde alle Tiere ohne Impfung mit `NOT EXISTS`.
-- 2. Warum stört der `NULL`-Eintrag in `impfung.tier_id` bei `NOT EXISTS` nicht,
--    während er `NOT IN` aushebelt?
-- 3. Warum ist `SELECT 1` oder `SELECT *` im `EXISTS`-Block semantisch egal?