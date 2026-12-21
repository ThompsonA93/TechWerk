package at.thauer.m13_klassenkomposition;

/**
 * Wird ausgelöst, wenn ein Use-Case einen Benutzer anhand seiner ID
 * sucht oder löschen möchte, dieser Benutzer aber nicht existiert.
 */
public class UserNotFoundException extends Exception {
    private static final long serialVersionUID = 1L;

    public UserNotFoundException(String message) {
        super(message);
    }
}