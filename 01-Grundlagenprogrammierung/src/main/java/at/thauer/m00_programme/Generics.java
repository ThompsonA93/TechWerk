package at.thauer.m00_programme;

/**
 * Zeigt eine generische Box, die mehrere Werte in einem Array speichert.
 */
public class Generics {

    public static void main(String[] args) {
        // Object erlaubt unterschiedliche Referenztypen in derselben Box.
        // int wird automatisch in Integer umgewandelt (Autoboxing).
        Box<Object> box = new Box<>();

        box.add("Hallo");
        box.add(42);
        box.add("Java");

        System.out.println("Inhalt der Box:");
        for (int i = 0; i < box.size(); i++) {
            System.out.println(box.get(i));
        }

        // remove() entfernt und liefert das zuletzt hinzugefügte Element.
        Object entfernt = box.remove();
        System.out.println("Entfernt: " + entfernt);

        System.out.println("Inhalt nach dem Entfernen:");
        for (int i = 0; i < box.size(); i++) {
            System.out.println(box.get(i));
        }
    }
}

/**
 * Speichert Werte des Typs T in einem internen Array.
 *
 * @param <T> Typ der gespeicherten Werte
 */
class Box<T> {

    private Object[] inhalt = new Object[2];
    private int anzahl = 0;

    /**
     * Fügt ein Element am Ende der Box hinzu.
     */
    public void add(T element) {
        if (anzahl == inhalt.length) {
            Object[] groesseresArray = new Object[inhalt.length * 2];

            for (int i = 0; i < inhalt.length; i++) {
                groesseresArray[i] = inhalt[i];
            }

            inhalt = groesseresArray;
        }

        inhalt[anzahl] = element;
        anzahl++;
    }

    /**
     * Entfernt das letzte Element und gibt es zurück.
     */
    @SuppressWarnings("unchecked")
    public T remove() {
        if (anzahl == 0) {
            throw new IllegalStateException("Die Box ist leer.");
        }

        anzahl--;
        T entferntesElement = (T) inhalt[anzahl];
        inhalt[anzahl] = null;

        return entferntesElement;
    }

    /**
     * Gibt das Element am angegebenen Index zurück.
     */
    @SuppressWarnings("unchecked")
    public T get(int index) {
        if (index < 0 || index >= anzahl) {
            throw new IndexOutOfBoundsException("Ungültiger Index: " + index);
        }

        return (T) inhalt[index];
    }

    /**
     * Gibt die Anzahl der gespeicherten Elemente zurück.
     */
    public int size() {
        return anzahl;
    }
}
