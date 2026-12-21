package at.thauer.m11_rekursionen;

/**
 * Schreibe einen einfachen JSON-Strukturprüfer, der mithilfe von
 * Rekursion prüft, ob geschweifte und eckige Klammern korrekt
 * verschachtelt und geschlossen sind.
 *
 * Die Prüfung soll:
 *      - Objekte mit { und } berücksichtigen
 *      - Arrays mit [ und ] berücksichtigen
 *      - verschachtelte Objekte und Arrays korrekt behandeln
 *      - Klammerzeichen innerhalb von JSON-Strings ignorieren
 *      - Escape-Zeichen innerhalb von Strings beachten, zum Beispiel \"
 *
 * Beispiele für gültige Verschachtelungen:
 *      {"a": [1, {"b": 2}]}
 *      [{"name": "Mia"}, {"name": "Noah"}]
 *
 * Beispiele für ungültige Verschachtelungen:
 *      {"a": [1, 2}
 *      [}]
 *
 * Implementiere eine rekursive Methode, die den Text prüft und true
 * zurückgibt, wenn alle Klammern korrekt geschlossen sind, andernfalls
 * false.
 *
 * Hinweis: Diese Aufgabe prüft nur die Klammerstruktur. Sie prüft nicht,
 * ob Schlüssel, Werte und Trennzeichen den vollständigen JSON-Regeln
 * entsprechen.
 */
public class JSONParser {
}
