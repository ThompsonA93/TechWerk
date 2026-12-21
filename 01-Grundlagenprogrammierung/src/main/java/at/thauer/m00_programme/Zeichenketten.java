package at.thauer.m00_programme;

/**
 * Zeigt wichtige String-Methoden und die Verwendung von StringBuilder.
 */
public class Zeichenketten {

    public static void main(String[] args) {
        String text = "  Java ist eine Programmiersprache.  ";

        // trim entfernt Leerzeichen am Anfang und Ende.
        String bereinigt = text.trim();
        System.out.println("Bereinigter Text: " + bereinigt);

        // length liefert die Anzahl der Zeichen.
        System.out.println("Länge: " + bereinigt.length());

        // charAt liefert das Zeichen an einem Index (beginnend bei 0).
        System.out.println("Zeichen am Index 0: " + bereinigt.charAt(0));

        // substring erstellt einen Teilstring. Das Ende ist exklusiv.
        System.out.println("Teilstring: " + bereinigt.substring(0, 4));

        // contains prüft, ob eine Zeichenfolge enthalten ist.
        System.out.println("Enthält \"Java\": " + bereinigt.contains("Java"));

        // indexOf liefert den ersten passenden Index oder -1, falls nicht gefunden.
        System.out.println("Index von \"ist\": " + bereinigt.indexOf("ist"));

        // equals vergleicht Inhalte. == vergleicht bei Strings nicht zuverlässig
        // den Textinhalt, sondern ob es dasselbe Objekt ist.
        String sprache = "Java";
        System.out.println("Inhalt ist gleich: " + sprache.equals("Java"));
        System.out.println("Ohne Beachtung der Groß-/Kleinschreibung: "
                + sprache.equalsIgnoreCase("java"));

        // Weitere nützliche Methoden.
        System.out.println("Beginnt mit Java: " + bereinigt.startsWith("Java"));
        System.out.println("Ersetzt: "
                + bereinigt.replace("Programmiersprache", "Sprache"));
        System.out.println("Großbuchstaben: " + sprache.toUpperCase());
        System.out.println("Leer oder leerer String: " + "".isEmpty());

        // Strings sind unveränderlich: Methoden wie replace erzeugen
        // einen neuen String, statt den ursprünglichen zu verändern.
        String original = "Hallo";
        String geaendert = original.replace("Hallo", "Guten Tag");
        System.out.println("Original: " + original);
        System.out.println("Geändert: " + geaendert);

        // StringBuilder eignet sich, wenn Text schrittweise verändert wird.
        StringBuilder builder = new StringBuilder();
        builder.append("Java");
        builder.append(" lernen");
        builder.insert(0, "Ich möchte ");

        System.out.println("StringBuilder: " + builder);

        // StringBuilder ist veränderbar. Diese Methoden ändern denselben Inhalt.
        builder.replace(0, 10, "Wir können");
        System.out.println("Nach replace: " + builder);

        // toString wandelt den StringBuilder in einen String um.
        String ergebnis = builder.toString();
        System.out.println("Als String: " + ergebnis);
    }
}
