package at.thauer.m00_programme;

/**
 * Zeigt Methoden, Caller und Callee, Method Overloading,
 * Rückgabewerte und Methodensignaturen.
 */
public class Methoden {

    public static void main(String[] args) {
        // main ist hier der Caller: Sie ruft andere Methoden auf.
        int summe = addiere(4, 7);

        // addiere ist bei diesem Aufruf der Callee.
        System.out.println("Summe: " + summe);

        // Derselbe Methodenname kann mit anderen Parametertypen
        // überladen werden.
        double kommazahlSumme = addiere(2.5, 1.75);
        System.out.println("Kommazahl-Summe: " + kommazahlSumme);

        // Diese Methode gibt keinen Wert zurück. Ihr Rückgabetyp ist void.
        begruesse("Mia");

        // Die Methode gibt einen boolean-Wert zurück.
        boolean istVolljaehrig = pruefeVolljaehrigkeit(20);
        System.out.println("Volljährig: " + istVolljaehrig);
    }

    /**
     * Addiert zwei int-Werte und gibt das Ergebnis als int zurück.
     */
    public static int addiere(int ersteZahl, int zweiteZahl) {
        return ersteZahl + zweiteZahl;
    }

    /**
     * Überladene Variante: Addiert zwei double-Werte.
     */
    public static double addiere(double ersteZahl, double zweiteZahl) {
        return ersteZahl + zweiteZahl;
    }

    /**
     * Gibt eine Begrüßung aus, liefert aber keinen Rückgabewert.
     */
    public static void begruesse(String name) {
        System.out.println("Hallo, " + name + "!");
    }

    /**
     * Gibt zurück, ob das angegebene Alter mindestens 18 ist.
     */
    public static boolean pruefeVolljaehrigkeit(int alter) {
        return alter >= 18;
    }
}
