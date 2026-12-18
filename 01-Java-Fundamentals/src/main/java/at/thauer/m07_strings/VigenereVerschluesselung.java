package at.thauer.m07_strings;

/**
 * Schreibe ein Programm, das einen Text mithilfe der Vigenère-
 * Verschlüsselung verschlüsselt.
 *
 * Lies einen Klartext und ein Schlüsselwort ein. Für jeden Buchstaben
 * des Klartexts wird der passende Buchstabe des Schlüsselworts verwendet.
 * Ist das Schlüsselwort zu kurz, wird es von vorne wiederholt.
 *
 * Für die Verschiebung gilt: A = 0, B = 1, C = 2, ..., Z = 25.
 * Addiere den Wert des Schlüsselbuchstabens zum Wert des Klartextbuchstabens.
 * Ist die Summe größer als 25, wird am Anfang des Alphabets weitergezählt.
 *
 * Beispiel:
 *      Schlüsselwort: HELP
 *      Klartext:      Ich kenne das
 *
 * Leerzeichen werden für dieses Beispiel entfernt und nicht verschlüsselt:
 *
 *      Klartext:      I C H K E N N E D A S
 *      Schlüssel:     H E L P H E L P H E L
 *                     ----------------------
 *      Verschlüsselt: P G S Z L R Y T K E D
 *
 *      Ergebnis: PGSZLRYTKED
 *
 * Leerzeichen und Satzzeichen im ursprünglichen Text sollen unverändert
 * bleiben und keine Stelle des Schlüsselworts verbrauchen. Erhalte die
 * Groß- und Kleinschreibung der Buchstaben. Verwende Arrays, um die
 * Zeichen zu verarbeiten.
 */

public class VigenereVerschluesselung {
}
