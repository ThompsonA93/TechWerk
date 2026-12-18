package at.thauer.m13_oop;

import java.util.ArrayList;
import java.util.List;

/**
 * Implementiert UserRepository und speichert Benutzer vorübergehend in einer
 * ArrayList. Die Daten bleiben nur so lange erhalten, wie das Programm
 * läuft.
 *
 * Achte beim Speichern darauf, dass jede Benutzer-ID eindeutig ist.
 */
public class InMemoryUserRepository implements UserRepository {
    @Override
    public void save(UserDTO user) {

    }

    @Override
    public UserDTO findById(int id) {
        return null;
    }

    @Override
    public boolean existsById(int id) {
        return false;
    }

    @Override
    public boolean deleteById(int id) {
        return false;
    }

    @Override
    public List<UserDTO> findAll() {
        return List.of();
    }
}