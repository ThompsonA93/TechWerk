package at.thauer.m00_programme;

/**
 * Zeigt vordefinierte und eigene Ausnahmen sowie null-Prüfungen,
 * try-catch und throws.
 */
public class Ausnahmen {

    public static void main(String[] args) {
        String eingabe = null;

        // Eine erwartbare null-Situation lässt sich oft direkt prüfen.
        if (eingabe == null) {
            System.out.println("Es wurde keine Eingabe übergeben.");
        } else {
            System.out.println("Eingabe: " + eingabe);
        }

        // Die Methode kann eine eigene checked Exception werfen.
        try {
            pruefePositiveZahl(-5);
            System.out.println("Die Zahl ist positiv.");
        } catch (UngueltigeZahlException e) {
            System.out.println("Fehler: " + e.getMessage());
        }

        // Vordefinierte Exception: Integer.parseInt wirft
        // NumberFormatException, wenn der Text keine gültige Zahl ist.
        try {
            int zahl = Integer.parseInt("keine Zahl");
            System.out.println("Zahl: " + zahl);
        } catch (NumberFormatException e) {
            System.out.println("Fehler beim Umwandeln: " + e.getMessage());
        }
    }

    /**
     * Wirft eine eigene Ausnahme, wenn die Zahl nicht positiv ist.
     *
     * throws kündigt an, dass diese Methode die Ausnahme weitergeben kann.
     */
    public static void pruefePositiveZahl(int zahl)
            throws UngueltigeZahlException {
        if (zahl <= 0) {
            throw new UngueltigeZahlException("Die Zahl muss positiv sein.");
        }
    }
}

/**
 * Eine eigene checked Exception.
 * Sie muss behandelt oder mit throws weitergegeben werden.
 */
class UngueltigeZahlException extends Exception {

    public UngueltigeZahlException(String meldung) {
        super(meldung);
    }
}
