package at.thauer.m00_programme;

import java.util.Arrays;

/**
 * Zeigt 1D- und 2D-Arrays, Indexierung und Sortierung.
 */
public class Felder {

    public static void main(String[] args) {
        // 1D-Array: eine Reihe von Werten desselben Datentyps.
        int[] zahlen = {42, 7, 19, 3, 25};

        // Array-Indizes beginnen bei 0.
        System.out.println("Erstes Element: " + zahlen[0]);
        System.out.println("Element am Index 2: " + zahlen[2]);

        // Die Länge gibt an, wie viele Elemente das Array enthält.
        System.out.println("Anzahl der Elemente: " + zahlen.length);

        // Arrays.sort sortiert das Array aufsteigend und verändert es direkt.
        Arrays.sort(zahlen);
        System.out.println("Sortiertes 1D-Array: " + Arrays.toString(zahlen));

        // 2D-Array: ein Array aus mehreren Zeilen.
        int[][] tabelle = {
                {8, 3, 5},
                {4, 9, 1}
        };

        // Zugriff mit zwei Indizes: zuerst Zeile, dann Spalte.
        System.out.println("Wert in Zeile 0, Spalte 1: " + tabelle[0][1]);

        // Die äußere Schleife geht durch die Zeilen,
        // die innere durch die Elemente jeder Zeile.
        System.out.println("Inhalt des 2D-Arrays:");
        for (int zeile = 0; zeile < tabelle.length; zeile++) {
            for (int spalte = 0; spalte < tabelle[zeile].length; spalte++) {
                System.out.print(tabelle[zeile][spalte] + " ");
            }
            System.out.println();
        }

        // Arrays.sort sortiert hier nur die angegebene Zeile.
        Arrays.sort(tabelle[0]);
        System.out.println("Sortierte erste Zeile: "
                + Arrays.toString(tabelle[0]));
    }
}
