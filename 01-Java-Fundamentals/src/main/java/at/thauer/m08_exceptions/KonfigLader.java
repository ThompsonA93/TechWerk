package at.thauer.m08_exceptions;

/**
 * Schreibe einen Konfigurationslader, der Einstellungen aus einer
 * Textdatei einliest.
 *
 * Die Datei enthält pro Zeile eine Einstellung im Format:
 *      schlüssel=wert
 *
 * Zum Beispiel:
 *      sprache=de
 *      lautstärke=70
 *
 * Implementiere eine Methode, die den Dateinamen entgegennimmt und die
 * Zeilen der Datei einliest. Verwende try-with-resources, damit die Datei
 * nach dem Lesen automatisch geschlossen wird.
 *
 * Behandle mögliche Fehler gezielt:
 *      - Fange IOException ab, falls die Datei nicht gelesen werden kann.
 *      - Melde eine ungültige Zeile, wenn darin das Trennzeichen "=" fehlt.
 *
 * Fange nicht pauschal Exception ab. Gib bei einem Fehler eine
 * verständliche Meldung aus, statt das Programm unerwartet zu beenden.
 *
 * Teste das Programm sowohl mit einer gültigen Konfigurationsdatei als
 * auch mit einem Dateinamen, zu dem keine Datei existiert.
 */
public class KonfigLader {
}
