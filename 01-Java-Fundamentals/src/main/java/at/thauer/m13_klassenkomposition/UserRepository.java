package at.thauer.m13_klassenkomposition;

import java.util.List;

/**
 * Definiert die grundlegenden Speicheraktionen für Benutzer.
 *
 * Die Implementierung kann die Daten zum Beispiel in einer ArrayList
 * speichern. Die Use-Cases sollen nur dieses Interface verwenden und
 * nicht von einer konkreten Speicherart abhängig sein.
 */
public interface UserRepository {

    /**
     * Speichert einen Benutzer.
     *
     * @param user der zu speichernde Benutzer
     */
    void save(UserDTO user);

    /**
     * Sucht einen Benutzer anhand seiner ID.
     *
     * @param id die gesuchte Benutzer-ID
     * @return der Benutzer oder null, wenn keiner gefunden wurde
     */
    UserDTO findById(int id);

    /**
     * Prüft, ob ein Benutzer mit dieser ID gespeichert ist.
     *
     * @param id die zu prüfende Benutzer-ID
     * @return true, wenn ein Benutzer mit dieser ID existiert
     */
    boolean existsById(int id);

    /**
     * Löscht einen Benutzer anhand seiner ID.
     *
     * @param id die ID des zu löschenden Benutzers
     * @return true, wenn ein Benutzer gefunden und gelöscht wurde
     */
    boolean deleteById(int id);

    /**
     * Gibt alle gespeicherten Benutzer zurück.
     *
     * @return eine Liste aller Benutzer
     */
    List<UserDTO> findAll();
}