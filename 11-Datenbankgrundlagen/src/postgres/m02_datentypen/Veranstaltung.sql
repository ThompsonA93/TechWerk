CREATE TYPE veranstaltungsstatus AS ENUM (
    'geplant',
    'ausverkauft',
    'abgesagt',
    'beendet'
);

CREATE TABLE veranstaltung (
    veranstaltung_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    kurzcode CHARACTER(6) NOT NULL UNIQUE,
    titel VARCHAR(150) NOT NULL,
    status veranstaltungsstatus NOT NULL DEFAULT 'geplant',
    beginn TIMESTAMP WITH TIME ZONE NOT NULL,
    einlass_ab TIME,
    abgesagt BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE ticket (
    ticket_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    veranstaltung_id INTEGER NOT NULL REFERENCES public.veranstaltung(veranstaltung_id),
    preis MONEY NOT NULL,
    steuersatz NUMERIC(5, 4) NOT NULL,
    gekauft_am TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    gueltig_ab DATE NOT NULL,
    qr_code BYTEA
);

/**
Diskussionsfragen:
1. NUMERIC und MONEY:
   Warum wirkt MONEY für einen Ticketpreis praktisch? Welche Probleme entstehen
   bei Speicherung, Berechnung, Export oder wechselnden lc_monetary-Einstellungen?
   Warum ist NUMERIC für Steuern und Summen meist verlässlicher?

2. CHARACTER(6):
   Was passiert beim Speichern kürzerer Kurzcodes? Wie beeinflussen Leerzeichen
   Vergleiche und Ausgaben? Wäre VARCHAR(6), TEXT (mit Regel) oder ein fester
   Code hier die bessere Wahl?

3. BYTEA:
   Speichert qr_code die Rohdaten/Zeichenkette des QR-Codes oder ein gerendertes
   Bild? Welche Vor- und Nachteile hat Ablage in der DB vs. externer Speicher?

4. Datum und Uhrzeit:
   Warum passt TIMESTAMPTZ für beginn und gekauft_am? Speichert PostgreSQL den
   ursprünglichen Zeitzonennamen (Antwort: nein, intern UTC)? Wann reicht TIME
   bei einlass_ab, und wann wird es kritisch?

5. BOOLEAN und ENUM:
   Ist abgesagt neben status = 'abgesagt' nötig? Welche widersprüchlichen
   Zustände können entstehen? Wann hilft ENUM, und warum sind Umbenennen oder
   Löschen von Werten in der Praxis oft sperrig?

6. Genauigkeit und Regeln:
   Passt NUMERIC(5, 4) für steuersatz (Anteil vs. Prozent, Wertebereich bis
   0.9999)? Welche CHECK-Constraints wären für Preis, Steuersatz und Gültigkeit
   sinnvoll?

7. Modellierung:
   Sollte preis direkt am Ticket hängen oder an einer Kategorie/Preisstufe? Was
   muss sich am Schema ändern, wenn Preise historisiert und wiederverwendet
   werden sollen?

Kontrollquery:
    SELECT
        table_name,
        column_name,
        data_type,
        character_maximum_length,
        numeric_precision,
        numeric_scale,
        is_nullable
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name IN ('veranstaltung', 'ticket')
    ORDER BY table_name, ordinal_position;
**/