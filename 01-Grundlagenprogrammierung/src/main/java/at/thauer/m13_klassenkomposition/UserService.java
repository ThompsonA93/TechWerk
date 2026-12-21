package at.thauer.m13_klassenkomposition;

/**
 * Implementiere die Anwendungslogik zur Verwaltung von Benutzern.
 *
 * Der UserService erhält ein UserRepository über den Konstruktor:
 *      - public UserService(UserRepository repository)
 *
 * Biete diese Use-Cases:
 *
 *      - registerUser(UserDTO user):
 *        Registriert einen Benutzer. Eine ID darf nur einmal vorkommen
 *        (bei bereits vorhandener ID z. B. IllegalArgumentException werfen).
 *
 *      - getUserById(int id) throws UserNotFoundException:
 *        Gibt den Benutzer mit dieser ID zurück. Wird keiner gefunden,
 *        wird eine UserNotFoundException ausgelöst.
 *
 *      - deleteUser(int id) throws UserNotFoundException:
 *        Löscht den Benutzer mit dieser ID. Wird keiner gefunden,
 *        wird eine UserNotFoundException ausgelöst.
 */
public class UserService {
}