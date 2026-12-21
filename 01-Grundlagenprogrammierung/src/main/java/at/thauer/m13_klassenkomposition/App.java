package at.thauer.m13_klassenkomposition;

/**
 * Startet die Anwendung und demonstriert die Benutzer-Use-Cases.
 *
 * App erstellt die konkrete Repository-Implementierung und übergibt sie
 * an den UserService. Anschließend ruft App die Use-Cases des Service auf:
 * Benutzer registrieren, abrufen und löschen.
 *
 * App verwendet das Repository nicht direkt.
 */
public class App {

    public static void main(String[] args) {


        /*  Erwartete Implementierung
        UserRepository repository = new InMemoryUserRepository();
        UserService service = new UserService(repository);

        UserDTO user = new UserDTO(
                1,
                "Ada Lovelace",
                "ada@example.com",
                UserStatus.ACTIVE
        );

        // Registrieren
        service.registerUser(user);
        System.out.println("Benutzer registriert.");

        // Abrufen
        try {
            UserDTO foundUser = service.getUserById(1);
            System.out.println("Gefunden: " + foundUser.getName());
        } catch (UserNotFoundException e) {
            System.out.println("Benutzer nicht gefunden: " + e.getMessage());
        }

        // Löschen
        try {
            service.deleteUser(1);
            System.out.println("Benutzer gelöscht.");
        } catch (UserNotFoundException e) {
            System.out.println("Benutzer konnte nicht gelöscht werden: "
                    + e.getMessage());
        }
        */
    }
}