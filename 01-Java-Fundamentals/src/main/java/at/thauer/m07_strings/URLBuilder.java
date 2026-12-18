package at.thauer.m07_strings;

/**
 * Schreibe ein Programm, das aus einzelnen Bestandteilen eine URL
 * zusammensetzt.
 *
 * Lies folgende Bestandteile ein:
 *      - Protokoll, zum Beispiel "https"
 *      - Domain, zum Beispiel "example.com"
 *      - Pfad, zum Beispiel "/suche"
 *      - optionale Parameter, zum Beispiel "q=java&seite=2"
 *      - optionalen Anker, zum Beispiel "ergebnisse"
 *
 * Setze die Bestandteile in dieser Reihenfolge zusammen:
 *
 *      protokoll://domain/pfad?parameter#anker
 *
 * Beispiel:
 *      Protokoll:  https
 *      Domain:     example.com
 *      Pfad:       /suche
 *      Parameter:  q=java&seite=2
 *      Anker:      ergebnisse
 *
 *      Ergebnis:   https://example.com/suche?q=java&seite=2#ergebnisse
 *
 * Parameter und Anker sind optional. Füge das Fragezeichen nur hinzu,
 * wenn Parameter vorhanden sind, und das #-Zeichen nur, wenn ein Anker
 * angegeben wurde. Achte darauf, keine doppelten Schrägstriche zwischen
 * Domain und Pfad zu erzeugen.
 *
 * Für diese Aufgabe müssen Sonderzeichen nicht URL-kodiert werden.
 */
public class URLBuilder {
}
