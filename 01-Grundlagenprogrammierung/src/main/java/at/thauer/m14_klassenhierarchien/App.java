package at.thauer.m14_klassenhierarchien;

/**
 * Entwickle eine Klassenhierarchie für ein Unternehmen, das an einem
 * Projekt arbeitet und Lehrlinge ausbildet.
 *
 * Verwende folgende Hierarchie:
 *
 *      Person
 *      └── Mitarbeiter
 *          ├── ProjektVerantwortlicher
 *          ├── Trainer
 *          │   └── Coach
 *          └── Lehrling
 *
 * Person ist die abstrakte Basisklasse und enthält den Namen einer Person.
 * Mitarbeiter ergänzt eine Mitarbeiternummer und eine abstrakte Methode,
 * mit der die jeweilige Person ihre Aufgabe beschreiben kann.
 *
 * ProjektVerantwortlicher, Trainer und Lehrling sind konkrete Klassen.
 * Coach ist eine spezielle Art von Trainer und erbt von Trainer.
 *
 * Überschreibe in jeder konkreten Klasse die Methode zur Beschreibung der
 * Aufgabe. Gib dabei beispielsweise aus, welches Projekt verantwortet wird,
 * welches Thema trainiert wird, wen der Coach unterstützt oder welchen Beruf
 * der Lehrling erlernt.
 *
 * Erzeuge in main mindestens ein Objekt jeder konkreten Klasse und speichere
 * die Objekte in einem Array vom Typ Mitarbeiter.
 *
 * Durchlaufe das Array und rufe für jedes Element die Methoden zur Ausgabe
 * der Personendaten und zur Beschreibung der Aufgabe auf.
 *
 * Obwohl die Elemente im Array als Mitarbeiter gespeichert sind, soll jeweils
 * die passende überschreibende Methode der konkreten Klasse ausgeführt werden.
 */
public class App {
}


