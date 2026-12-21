package at.thauer.m00_programme;

/**
 * Zeigt Verzweigungen mit if-else-if-else und switch
 * sowie eine For-Each-Schleife.
 */
public class Verzweigungen {

    public static void main(String[] args) {
        int punktzahl = 82;

        // if-else-if-else: prüft Bedingungen der Reihe nach.
        if (punktzahl >= 90) {
            System.out.println("Note: Sehr gut");
        } else if (punktzahl >= 75) {
            System.out.println("Note: Gut");
        } else if (punktzahl >= 60) {
            System.out.println("Note: Genügend");
        } else {
            System.out.println("Note: Nicht genügend");
        }

        // switch: wählt einen Zweig anhand eines einzelnen Werts aus.
        int wochentag = 3;

        switch (wochentag) {
            case 1:
                System.out.println("Montag");
                break;
            case 2:
                System.out.println("Dienstag");
                break;
            case 3:
                System.out.println("Mittwoch");
                break;
            default:
                System.out.println("Ein anderer Wochentag");
                break;
        }

        // For-Each: führt den Schleifenrumpf für jedes Element im Array aus.
        // Die Variable farbe enthält jeweils das aktuelle Element.
        String[] farben = {"Rot", "Grün", "Blau"};

        for (String farbe : farben) {
            System.out.println("Farbe: " + farbe);
        }
    }
}
