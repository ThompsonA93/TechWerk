package at.thauer.m00_programs;

import java.util.Scanner;

/**
 * Einstiegsprogramm {@code InputOutput}: Zeigt, wie ein Java-Programm Text von der Tastatur
 * einliest und mit einer Begrüßung wieder ausgibt.
 *
 * <ul>
 *   <li><b>Paket ({@code package}):</b> Wie ein Ordner, damit Java Klassen sauber sortieren kann.</li>
 *   <li><b>Import ({@code import}):</b> Holt ein fertiges Werkzeug (hier {@code Scanner}) ins Programm.</li>
 *   <li><b>Klasse ({@code class}):</b> Der Bauplan oder Rahmen, in dem Java-Code steht.</li>
 *   <li><b>Startmethode ({@code main}):</b> Der Einstiegspunkt, an dem das Ausführen beginnt.</li>
 * </ul>
 */
public class InputOutput {

    /**
     * Startpunkt des Programms. Wartet auf eine Textzeile aus der Standardeingabe (Tastatur)
     * und gibt {@code "Hello <Eingabe>"} auf der Standardausgabe (Konsole) aus.
     *
     * <p>Hinweis: In vielen älteren Lehrbüchern steht dort {@code public static void main(String[] args)}.
     * In neueren Java-Versionen ist die verkürzte Form ohne Parameter möglich.</p>
     */
    public static void main() {

        /*
         * Erzeugt ein Scanner-Objekt (`new Scanner(...)`) und verbindet es mit `System.in`
         * (der Tastatur-/Standardeingabe). Mit `Scanner s =` gibst du diesem Werkzeug den
         * Namen `s`, damit du es in den nächsten Zeilen benutzen kannst.
         */
        Scanner s = new Scanner(System.in);

        /*
         * Liest eine komplette Zeile bis zum Drücken von Enter ein (`s.nextLine()`) und
         * speichert den Text als `String` (Zeichenkette) in der Variablen `user`.
         */
        String user = s.nextLine();

        /*
         * Gibt den Text `"Hello "` zusammen mit dem Inhalt von `user` auf der Konsole aus
         * und macht danach einen Zeilenumbruch (`println`).
         */
        System.out.println("Hello " + user);
    }
}