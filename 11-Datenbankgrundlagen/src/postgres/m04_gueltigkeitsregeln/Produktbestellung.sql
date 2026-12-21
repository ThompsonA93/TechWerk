CREATE TABLE kunde (
    kunde_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email VARCHAR(254) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL
);

CREATE TABLE produkt (
    produkt_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL,
    preis_euro NUMERIC(10, 2) NOT NULL,
    lagerbestand INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT produkt_preis_nicht_negativ CHECK (preis_euro >= 0),
    CONSTRAINT produkt_lagerbestand_nicht_negativ CHECK (lagerbestand >= 0)
);

CREATE TABLE bestellung (
    bestellung_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    kunde_id INTEGER NOT NULL
        REFERENCES kunde(kunde_id) ON DELETE RESTRICT,
    erstellt_am TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'offen',
    CONSTRAINT bestellung_status_gueltig
        CHECK (status IN ('offen', 'bezahlt', 'versendet', 'storniert'))
);

CREATE TABLE bestellposition (
    bestellung_id BIGINT NOT NULL
        REFERENCES bestellung(bestellung_id) ON DELETE CASCADE,
    produkt_id INTEGER NOT NULL
        REFERENCES produkt(produkt_id) ON DELETE RESTRICT,
    menge INTEGER NOT NULL,
    einzelpreis_euro NUMERIC(10, 2) NOT NULL,
    PRIMARY KEY (bestellung_id, produkt_id),
    CONSTRAINT position_menge_positiv CHECK (menge > 0),
    CONSTRAINT position_preis_nicht_negativ CHECK (einzelpreis_euro >= 0)
);

/**
Diskussionsfragen:

1. **Gültige Werte:** Welche ungültigen Daten verhindern die CHECK-Constraints?
   Welche Regeln fehlen noch, etwa für leere Namen oder eine E-Mail-Adresse,
   die nur aus Leerzeichen besteht? Reicht ein einfacher CHECK für eine
   sinnvolle E-Mail-Validierung?

2. **Primär- und Unique-Constraints:** Warum sind `kunde_id`, `produkt_id`
   und `bestellung_id` Primärschlüssel? Was verhindert `UNIQUE` bei `email`
   und `sku`? Sollte bei E-Mail-Adressen Groß-/Kleinschreibung eine Rolle
   spielen?

3. **Fremdschlüssel:** Was passiert, wenn eine Bestellung auf einen
   nicht vorhandenen Kunden verweist? Warum verhindert `ON DELETE RESTRICT`
   das Löschen eines Kunden mit Bestellungen, während `ON DELETE CASCADE`
   beim Löschen einer Bestellung auch deren Positionen entfernt?

4. **Zusammengesetzter Primärschlüssel:** Was verhindert
   `PRIMARY KEY (bestellung_id, produkt_id)`? Kann ein Produkt damit
   mehrfach als separate Position derselben Bestellung eingetragen werden?
   Wann wäre stattdessen eine eigene `bestellposition_id` sinnvoll?

**/
