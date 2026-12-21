package at.thauer.m00_programme;

/**
 * Zeigt Kapselung, Abstraktion und Komposition.
 */
public class Klassenkomposition {

    public static void main(String[] args) {
        Wassertank tank = new Wassertank(1000);
        tank.fuellen(500);

        // Komposition: Eine Klasse verwendet eine weitere
        Kaffeemaschine maschine = new Kaffeemaschine(tank);

        // Abstraktion: Die Maschine wird über das Interface bedient.
        Bedienbar geraet = maschine;
        geraet.einschalten();

        maschine.kaffeeZubereiten(150);

        System.out.println("Wasser im Tank: "
                + maschine.getWasserstand() + " ml");

        geraet.ausschalten();
    }
}

/**
 * Interface: beschreibt, welche Bedienmöglichkeiten ein Gerät anbietet,
 * ohne festzulegen, wie sie umgesetzt werden.
 */
interface Bedienbar {
    void einschalten();

    void ausschalten();
}

/**
 * Komponente: speichert und verwaltet den Wasserstand.
 */
class Wassertank {

    // Kapselung: Diese Felder sind nur innerhalb der Klasse direkt zugänglich.
    private final int kapazitaet;
    private int wasserstand;

    public Wassertank(int kapazitaet) {
        if (kapazitaet <= 0) {
            throw new IllegalArgumentException(
                    "Die Kapazität muss größer als 0 sein.");
        }

        this.kapazitaet = kapazitaet;
        this.wasserstand = 0;
    }

    public void fuellen(int menge) {
        if (menge <= 0) {
            throw new IllegalArgumentException(
                    "Die Füllmenge muss größer als 0 sein.");
        }

        wasserstand += menge;

        if (wasserstand > kapazitaet) {
            wasserstand = kapazitaet;
        }
    }

    public boolean wasserEntnehmen(int menge) {
        if (menge <= 0 || menge > wasserstand) {
            return false;
        }

        wasserstand -= menge;
        return true;
    }

    public int getWasserstand() {
        return wasserstand;
    }
}

/**
 * Die Kaffeemaschine besitzt einen Wassertank:
 * Das ist Komposition – ein Objekt verwendet ein anderes Objekt als Teil.
 */
class Kaffeemaschine implements Bedienbar {

    private final Wassertank wassertank;
    private boolean eingeschaltet;

    public Kaffeemaschine(Wassertank wassertank) {
        if (wassertank == null) {
            throw new IllegalArgumentException(
                    "Die Kaffeemaschine benötigt einen Wassertank.");
        }

        this.wassertank = wassertank;
        this.eingeschaltet = false;
    }

    @Override
    public void einschalten() {
        eingeschaltet = true;
        System.out.println("Kaffeemaschine eingeschaltet.");
    }

    @Override
    public void ausschalten() {
        eingeschaltet = false;
        System.out.println("Kaffeemaschine ausgeschaltet.");
    }

    public void kaffeeZubereiten(int wasserMenge) {
        if (!eingeschaltet) {
            System.out.println("Die Maschine ist ausgeschaltet.");
        } else if (wassertank.wasserEntnehmen(wasserMenge)) {
            System.out.println("Kaffee zubereitet.");
        } else {
            System.out.println("Nicht genug Wasser im Tank.");
        }
    }

    public int getWasserstand() {
        return wassertank.getWasserstand();
    }
}
