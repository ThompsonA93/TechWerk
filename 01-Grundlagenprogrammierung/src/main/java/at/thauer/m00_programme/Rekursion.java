package at.thauer.m00_programme;

/**
 * Berechnet 3n - 5x * 2f + 8k schrittweise
 * mit rekursiver Addition, Subtraktion und Multiplikation.
 */
public class Rekursion {

    public static void main(String[] args) {
        int n = 4;
        int x = 2;
        int f = 3;
        int k = 1;

        // Prepare: einzelne Formelbestandteile berechnen
        int dreiN = mul(3, n);
        int fuenfX = mul(5, x);
        int zweiF = mul(2, f);
        int achtK = mul(8, k);

        System.out.println("Eingabewerte: n = " + n + ", x = " + x
                + ", f = " + f + ", k = " + k);

        System.out.println("\nPrepare:");
        System.out.println("3n = 3 * " + n + " = " + dreiN);
        System.out.println("5x = 5 * " + x + " = " + fuenfX);
        System.out.println("2f = 2 * " + f + " = " + zweiF);
        System.out.println("8k = 8 * " + k + " = " + achtK);

        // Calculate: die Formel Schritt für Schritt auswerten
        int fuenfXMalZweiF = mul(fuenfX, zweiF);
        int dreiNMinusProdukt = sub(dreiN, fuenfXMalZweiF);
        int ergebnis = add(dreiNMinusProdukt, achtK);

        System.out.println("\nCalculate:");
        System.out.println("5x * 2f = " + fuenfX + " * " + zweiF
                + " = " + fuenfXMalZweiF);
        System.out.println("3n - 5x * 2f = " + dreiN + " - "
                + fuenfXMalZweiF + " = " + dreiNMinusProdukt);
        System.out.println("3n - 5x * 2f + 8k = " + dreiNMinusProdukt
                + " + " + achtK + " = " + ergebnis);
    }

    /**
     * Addiert zwei int-Werte rekursiv.
     */
    public static int add(int a, int b) {
        if (b == 0) {
            return a;
        }

        if (b > 0) {
            return add(a + 1, b - 1);
        }

        return add(a - 1, b + 1);
    }

    /**
     * Subtrahiert b rekursiv von a.
     */
    public static int sub(int a, int b) {
        if (b == 0) {
            return a;
        }

        if (b > 0) {
            return sub(a - 1, b - 1);
        }

        return sub(a + 1, b + 1);
    }

    /**
     * Multipliziert a und b durch wiederholte Aufrufe von add().
     */
    public static int mul(int a, int b) {
        if (b == 0) {
            return 0;
        }

        if (b > 0) {
            return add(a, mul(a, b - 1));
        }

        return sub(mul(a, b + 1), a);
    }
}
