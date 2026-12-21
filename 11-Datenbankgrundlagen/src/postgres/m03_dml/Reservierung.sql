CREATE TYPE reservierungsstatus AS ENUM (
    'angefragt',
    'bestaetigt',
    'storniert',
    'abgeschlossen'
);

CREATE TABLE public.zimmer (
    zimmer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    zimmercode CHARACTER(5) NOT NULL UNIQUE,
    zimmertyp VARCHAR(40) NOT NULL,
    verfuegbar BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE public.reservierung (
    reservierung_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    zimmer_id INTEGER NOT NULL REFERENCES public.zimmer(zimmer_id),
    status reservierungsstatus NOT NULL DEFAULT 'angefragt',
    anreise DATE NOT NULL,
    abreise DATE NOT NULL,
    erstellt_am TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    naechte SMALLINT NOT NULL,
    preis_pro_nacht NUMERIC(8, 2) NOT NULL,
    kaution MONEY,
    buchungsbeleg BYTEA,
    CHECK (abreise > anreise),
    CHECK (naechte > 0),
    CHECK (preis_pro_nacht >= 0)
);

-- 1. Lege zwei Zimmer an (z. B. 'R-101' und 'RM-02') und prüfe mit LENGTH(zimmercode), wie CHAR(5) sich verhält.
-- 2. Erstelle eine Reservierung mit status = 'angefragt' und lasse dir reservierung_id sowie erstellt_am per RETURNING ausgeben.
-- 3. Stelle den Status derselben Reservierung auf 'bestaetigt' um.
-- 4. Versuche ein DELETE auf das referenzierte Zimmer – erkläre, warum der Foreign Key blockiert.