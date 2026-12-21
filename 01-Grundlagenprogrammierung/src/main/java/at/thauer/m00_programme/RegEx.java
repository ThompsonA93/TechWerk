package at.thauer.m00_programme;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Zeigt, wie reguläre Ausdrücke (Regex) in Java erstellt
 * und zum Prüfen und Finden von Text verwendet werden.
 */
public class RegEx {

    public static void main(String[] args) {
        // Regex für eine einfache Kennung:
        // ^ = Anfang, [A-Z] = ein Großbuchstabe,
        // \\d{3} = genau drei Ziffern, $ = Ende.
        String kennung = "A123";
        Pattern kennungsMuster = Pattern.compile("^[A-Z]\\d{3}$");
        Matcher kennungsPruefung = kennungsMuster.matcher(kennung);

        // matches prüft, ob der gesamte Text zum Muster passt.
        if (kennungsPruefung.matches()) {
            System.out.println("Die Kennung ist gültig.");
        } else {
            System.out.println("Die Kennung ist ungültig.");
        }

        // find sucht im Text nach einem passenden Teil.
        String text = "Bestellung 4812 ist unterwegs. Paket 7350 kommt später.";
        Pattern zahlenMuster = Pattern.compile("\\d+");
        Matcher zahlenSuche = zahlenMuster.matcher(text);

        System.out.println("Gefundene Zahlen:");
        while (zahlenSuche.find()) {
            System.out.println(zahlenSuche.group());
        }

        // Eine Gruppe in Klammern lässt sich mit group(1) auslesen.
        Pattern namensMuster = Pattern.compile("Name: (\\w+)");
        Matcher namensSuche = namensMuster.matcher("Name: Lina");

        if (namensSuche.find()) {
            System.out.println("Gefundener Name: " + namensSuche.group(1));
        }

        // replaceAll ersetzt alle passenden Stellen im Text.
        String textMitSternen = zahlenMuster.matcher(text).replaceAll("***");
        System.out.println("Zahlen ersetzt: " + textMitSternen);
    }
}
