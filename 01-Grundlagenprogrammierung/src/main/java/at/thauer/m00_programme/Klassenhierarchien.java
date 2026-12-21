package at.thauer.m00_programme;

/**
 * Zeigt eine Klassenhierarchie und Polymorphismus.
 */
public class Klassenhierarchien {

    public static void main(String[] args) {
        // Verschiedene Unterklassen lassen sich gemeinsam
        // als Haushaltsgeraet speichern.
        Haushaltsgeraet[] geraete = {
                new Ofen("Kaffeemaschine", 1200),
                new Staubsauger("Staubsauger", 800)
        };

        // Polymorphismus: Aufgerufen wird jeweils die überschreibende
        // betreiben()-Methode des konkreten Gerätetyps.
        for (Haushaltsgeraet geraet : geraete) {
            geraet.beschreiben();
            geraet.betreiben();
            System.out.println();
        }
    }
}

/**
 * A: gemeinsame Basisklasse aller Haushaltsgeräte.
 */
abstract class Haushaltsgeraet {

    private final String name;

    public Haushaltsgeraet(String name) {
        this.name = name;
    }

    public void beschreiben() {
        System.out.println("Gerät: " + name);
    }

    public abstract void betreiben();
}

/**
 * B: elektrisches Haushaltsgerät erbt von Haushaltsgeraet
 */
abstract class ElektrischesGeraet extends Haushaltsgeraet {

    private final int leistungInWatt;

    public ElektrischesGeraet(String name, int leistungInWatt) {
        super(name);
        this.leistungInWatt = leistungInWatt;
    }

    public int getLeistungInWatt() {
        return leistungInWatt;
    }
}

/**
 * C: Küchengerät erbt von ElektrischesGeraet
 */
abstract class Kuechengeraet extends ElektrischesGeraet {

    public Kuechengeraet(String name, int leistungInWatt) {
        super(name, leistungInWatt);
    }
}

/**
 * Konkretes Gerät in der Hierarchie:
 * Haushaltsgeraet → ElektrischesGeraet → Kuechengeraet → Ofen
 */
class Ofen extends Kuechengeraet {

    public Ofen(String name, int leistungInWatt) {
        super(name, leistungInWatt);
    }

    @Override
    public void betreiben() {
        System.out.println("Der Ofen backt Brot.");
        System.out.println("Leistung: " + getLeistungInWatt() + " W");
    }
}

/**
 * D: Staubsauger erbt direkt von ElektrischesGeraet.
 * Er ist dadurch auch ein Haushaltsgeraet.
 */
class Staubsauger extends ElektrischesGeraet {

    public Staubsauger(String name, int leistungInWatt) {
        super(name, leistungInWatt);
    }

    @Override
    public void betreiben() {
        System.out.println("Der Staubsauger saugt Staub auf.");
        System.out.println("Leistung: " + getLeistungInWatt() + " W");
    }
}
