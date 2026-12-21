package at.thauer.m00_programme;

/**
 * Zeigt wichtige primitive Datentypen und den Datentyp String.
 *
 * Primitive Datentypen speichern einzelne Werte. String ist ein Referenztyp
 * und wird für Text verwendet.
 */
public class Datentypen {

    public static void main(String[] args) {
        // Ganze Zahlen: byte, short, int und long
        byte kleineZahl = 100;
        short mittlereZahl = 30_000;
        int ganzeZahl = 2_000_000_000;
        long grosseZahl = 9_000_000_000L; // L kennzeichnet einen long-Wert

        // Kommazahlen: float und double
        float einfacheKommazahl = 3.14f; // f kennzeichnet einen float-Wert
        double genaueKommazahl = 3.141592653589793;

        // Einzelnes Zeichen und Wahrheitswert
        char zeichen = 'A';
        boolean istJavaInteressant = true;

        // Text: String ist kein primitiver Datentyp, sondern quasi ein Array von Characters
        String sprache = "Java";

        System.out.println("byte: " + kleineZahl);
        System.out.println("short: " + mittlereZahl);
        System.out.println("int: " + ganzeZahl);
        System.out.println("long: " + grosseZahl);
        System.out.println("float: " + einfacheKommazahl);
        System.out.println("double: " + genaueKommazahl);
        System.out.println("char: " + zeichen);
        System.out.println("boolean: " + istJavaInteressant);
        System.out.println("String: " + sprache);
    }
}
