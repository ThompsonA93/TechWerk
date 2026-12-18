package at.thauer.m08_exceptions;

/**
 * Schreibe einen Pfad-Validator, der einen vom Benutzer eingegebenen
 * Dateipfad überprüft.
 *
 * Implementiere eine Methode, die einen String entgegennimmt und prüft:
 *      - Ist die Eingabe null oder leer, gib eine passende Meldung aus.
 *      - Lässt sich daraus ein gültiger Path erstellen?
 *      - Existiert der Pfad?
 *      - Verweist der Pfad auf eine reguläre Datei?
 *
 * Verwende dafür die Klassen Path und Files aus java.nio.file.
 * Fange eine InvalidPathException gezielt ab, falls der Pfad syntaktisch
 * ungültig ist. Prüfe Existenz und Dateityp mit normalen Bedingungen,
 * statt dafür try-catch zu verwenden.
 *
 * Gib für jeden Fall eine verständliche Rückmeldung aus und teste die
 * Methode mit einem gültigen Dateipfad, einem nicht existierenden Pfad
 * und einer ungültigen Eingabe.
 */
public class PfadValidator {
}
