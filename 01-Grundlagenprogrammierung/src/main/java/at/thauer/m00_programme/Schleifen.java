package at.thauer.m00_programme;

/**
 * Zeigt drei Schleifenarten: while, do-while und for.
 */
public class Schleifen {

    public static void main(String[] args) {
        // while: prüft die Bedingung vor jedem Durchlauf.
        int whileZaehler = 1;

        while (whileZaehler <= 3) {
            System.out.println("while-Durchlauf: " + whileZaehler);
            whileZaehler++;
        }

        // do-while: führt den Schleifenrumpf mindestens einmal aus,
        // weil die Bedingung erst danach geprüft wird.
        int doWhileZaehler = 1;

        do {
            System.out.println("do-while-Durchlauf: " + doWhileZaehler);
            doWhileZaehler++;
        } while (doWhileZaehler <= 3);

        // for: eignet sich, wenn die Anzahl der Durchläufe bekannt ist.
        // Aufbau: Initialisierung; Bedingung; Aktualisierung
        for (int forZaehler = 1; forZaehler <= 3; forZaehler++) {
            System.out.println("for-Durchlauf: " + forZaehler);
        }
    }
}
