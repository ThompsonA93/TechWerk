package at.thauer.m00_programme;

/**
 * Erstellt ein Objekt meinAuto der Klasse Auto und verwendet dessen Felder und Methoden.
 */
public class Klassen {

    public static void main(String[] args) {
        Auto meinAuto = new Auto("Toyota", "Corolla", 2022);

        meinAuto.anzeigen();
        meinAuto.beschleunigen(20);

        System.out.println("Aktuelle Geschwindigkeit: "
                + meinAuto.getGeschwindigkeit() + " km/h");
    }
}

/**
 * Eine einfache Klasse mit Feldern und Methoden.
 * Wird per Konvention in eine eigene Datei geschrieben.
 */
class Auto {

    // Felder speichern den Zustand eines Auto-Objekts.
    private String marke;
    private String modell;
    private int baujahr;
    private int geschwindigkeit;

    // Der Konstruktor setzt die Anfangswerte der Felder.
    public Auto(String marke, String modell, int baujahr) {
        this.marke = marke;
        this.modell = modell;
        this.baujahr = baujahr;
        this.geschwindigkeit = 0;
    }

    // Methode: Gibt Informationen zum Auto aus.
    public void anzeigen() {
        System.out.println("Auto: " + marke + " " + modell
                + " (" + baujahr + ")");
    }

    // Methode: Erhöht die Geschwindigkeit.
    public void beschleunigen(int wert) {
        if (wert > 0) {
            geschwindigkeit += wert;
        }
    }

    // Methode: Gibt den aktuellen Wert der Geschwindigkeit zurück.
    public int getGeschwindigkeit() {
        return geschwindigkeit;
    }
}
