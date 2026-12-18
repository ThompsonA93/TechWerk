package at.thauer.m08_exceptions;

/**
 * Schreibe einen Eingaben-Parser, der einen Text in eine ganze Zahl
 * umwandelt.
 *
 * Implementiere eine Methode, die einen String entgegennimmt und einen
 * int-Wert zurückgibt.
 *
 * Behandle zwei unterschiedliche Fälle:
 *
 *      1. Ist der String null, prüfe das ausdrücklich mit
 *         "eingabe == null" und gib eine passende Fehlermeldung aus.
 *         Das ist eine normale Bedingungsprüfung mit if.
 *
 *      2. Versuche, den String mit Integer.parseInt() umzuwandeln.
 *         Enthält er keine gültige ganze Zahl, wirft Java eine
 *         NumberFormatException. Fange diese gezielt mit try-catch ab
 *         und gib eine passende Fehlermeldung aus.
 *
 * Verwende kein catch(Exception e), sondern fange nur die erwartete
 * NumberFormatException ab. Ein try-catch-Block prüft nicht vorsorglich
 * eine Bedingung, sondern behandelt eine Ausnahme, die während der
 * Ausführung auftreten kann.
 *
 * Teste die Methode mit einer gültigen Zahl, einem ungültigen Text und
 * einem null-Wert.
 */
public class EingabenParser {
}
