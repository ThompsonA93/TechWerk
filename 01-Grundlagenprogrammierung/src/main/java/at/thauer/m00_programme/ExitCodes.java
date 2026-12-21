package at.thauer.m00_programme;

import java.util.Scanner;

/**
 * Untersuche Exit-Codes eines Java-Programms.
 *
 * Gibt der Benutzer eine positive Zahl ein, endet das Programm mit Exit-Code 0.
 * Bei einer Zahl kleiner oder gleich 0 endet es mit Exit-Code 1.
 */
public class ExitCodes {

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        System.out.print("Gib eine Zahl ein: ");

        if (!scanner.hasNextInt()) {
            System.err.println("Fehler: Bitte eine ganze Zahl eingeben.");
            System.exit(1);
        }

        int zahl = scanner.nextInt();

        if (zahl > 0) {
            System.out.println("Erfolg: Die Zahl ist positiv.");
            System.exit(0);
        } else {
            System.err.println("Fehler: Die Zahl ist nicht positiv.");
            System.exit(1);
        }
    }
}
