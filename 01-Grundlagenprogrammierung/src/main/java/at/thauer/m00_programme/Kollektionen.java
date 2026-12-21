package at.thauer.m00_programme;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

/**
 * Zeigt die Collections ArrayList und HashMap.
 */
public class Kollektionen {

    public static void main(String[] args) {
        // ArrayList speichert mehrere Werte in einer geordneten Liste.
        // <String> legt fest, dass die Liste Strings enthält.
        ArrayList<String> obst = new ArrayList<>();

        obst.add("Apfel");
        obst.add("Birne");
        obst.add("Banane");

        System.out.println("Erstes Element: " + obst.get(0));
        System.out.println("Anzahl der Elemente: " + obst.size());
        System.out.println("Enthält Birne: " + obst.contains("Birne"));

        // Eine ArrayList kann ihre Größe dynamisch verändern.
        obst.remove("Birne");

        System.out.println("Obst in der Liste:");
        for (String frucht : obst) {
            System.out.println("- " + frucht);
        }

        // HashMap speichert Schlüssel-Wert-Paare.
        // Hier ist der Schlüssel ein String und der Wert ein Integer.
        HashMap<String, Integer> punkte = new HashMap<>();

        punkte.put("Mia", 12);
        punkte.put("Noah", 9);
        punkte.put("Lea", 15);

        // Mit dem Schlüssel wird der zugehörige Wert abgerufen.
        System.out.println("Punkte von Mia: " + punkte.get("Mia"));

        // getOrDefault liefert einen Ersatzwert, wenn der Schlüssel fehlt.
        System.out.println("Punkte von Alex: "
                + punkte.getOrDefault("Alex", 0));

        System.out.println("Enthält Lea: " + punkte.containsKey("Lea"));

        // Über entrySet lassen sich Schlüssel und Werte gemeinsam durchlaufen.
        System.out.println("Punktestand:");
        for (Map.Entry<String, Integer> eintrag : punkte.entrySet()) {
            System.out.println(eintrag.getKey() + ": " + eintrag.getValue());
        }
    }
}
