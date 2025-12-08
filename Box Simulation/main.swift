//  Project: BOX SIMULATION
//  main.swift
//
//
//  Created by Arjang Khademi on 01.12.25.
//
/*
  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗
 ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝
 ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗
 ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║
 ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝
*/


// MARK: ╔═══ [ BOX SIMULATION v0.1 ] ═══╗
// MARK: ║          main.swift           ║
// MARK: ╚═══════════════════════════════╝
import Foundation
/// Kleine Utility-Funktion für sanfte Konsolen-Pausen
func pause(_ sekunden: Double) {
    usleep(useconds_t(sekunden * 1_000_000))   // Sekunden → Mikrosekunden
}



// MARK: ╔ [ TASK #84 ] ══════════╗
// MARK: ║ PROJEKT INITIALISIEREN ║
// MARK: ╚════════════════════════╝
print("\n══════════[ #84 BOX-SIMULATION INITIALISIERT ]══════════\n")
pause(0.3)

// Einführungstext
print("┌────────────── Box Simulation ───────────────┐")
print("│ Willkommen! Dieses Projekt simuliert Boxer,")
print("│ ihre Attribute und Kämpfe im Trainingsmodus.")
print("│ Heute starten wir nur das Grundgerüst.")
print("└──────────────────────────────────────────────┘\n")

pause(0.4)

print("Systemstatus: OK ✓")
print("Umgebung geladen... ✓")
print("Bereit für die nächsten Tasks!\n")
pause(0.3)


// MARK: ╔ [ TASK #87 ] ══════╗
// MARK: ║ INSTANZEN ERZEUGEN ║
// MARK: ╚════════════════════╝
print("\n══════════[ #87 INSTANZEN ERZEUGEN ]══════════\n")
pause(0.3)

// Boxer-Instanzen
let boxerA = Boxer(
    vorname: "Dante",
    nachname: "Reign",
    alter: 29,
    nationalitaet: "Deutschland",
    lebenspunkte: 120,
    kampfstaerke: 18,
    ausdauer: 85,
    trefferquote: 72
)

let boxerB = Boxer(
    vorname: "Kazuki",
    nachname: "Kage",
    alter: 27,
    nationalitaet: "Japan",
    lebenspunkte: 110,
    kampfstaerke: 20,
    ausdauer: 78,
    trefferquote: 69
)

// BoxingRing-Instanzen
let indoorRing = BoxingRing(
    name: "Champions Arena",
    land: "Deutschland",
    anzahlZuschauer: 15000,
    outdoor: false
)

let outdoorRing = BoxingRing(
    name: "Desert Storm Arena",
    land: "Vereinigte Arabische Emirate",
    anzahlZuschauer: 32000,
    outdoor: true
)

// Erste Programmausgabe
print("Guten Tag zum heutigen Kampf in der \(indoorRing.name)!")
print("\(boxerA.vorname) \(boxerA.nachname) tritt an gegen \(boxerB.vorname) \(boxerB.nachname).")
print("Der Kampf findet \(indoorRing.outdoor ? "unter freiem Himmel" : "im Indoor-Bereich") statt.\n")
pause(0.3)



// MARK: ╔ [ TASK #88 ] ═══════════╗
// MARK: ║   FAVORIT BESTIMMEN     ║
// MARK: ╚═════════════════════════╝
print("\n══════════[ #88 FAVORIT BESTIMMEN ]══════════\n")
pause(0.3)

// Gesamtwerte berechnen
let gesamtA = boxerA.lebenspunkte + boxerA.kampfstaerke + boxerA.ausdauer + boxerA.trefferquote
let gesamtB = boxerB.lebenspunkte + boxerB.kampfstaerke + boxerB.ausdauer + boxerB.trefferquote

print("Gesamtwert \(boxerA.vorname) \(boxerA.nachname): \(gesamtA)")
print("Gesamtwert \(boxerB.vorname) \(boxerB.nachname): \(gesamtB)\n")
pause(0.3)

// Favoriten bestimmen
if gesamtA > gesamtB {
    print("👉 Favorit des Kampfes ist: \(boxerA.vorname) \(boxerA.nachname) 🔥")
} else if gesamtB > gesamtA {
    print("👉 Favorit des Kampfes ist: \(boxerB.vorname) \(boxerB.nachname) ⚡️")
} else {
    print("👉 Beide Boxer sind exakt gleich stark – kein klarer Favorit! 🤝")
}

print()
pause(0.3)


// MARK: ╔ [ TASK #89 ] ═════════╗
// MARK: ║   Alter berechnen     ║
// MARK: ╚═══════════════════════╝
print("\n══════════[ #89 ALTER BERECHNEN ]══════════\n")
let formatter = DateFormatter()
formatter.dateFormat = "dd.MM.yyyy"

let mike = Boxer(
    vorname: "Mike",
    nachname: "Tyson",
    geburtsdatum: formatter.date(from: "30.06.1966")!,
    nationalitaet: "USA",
    lebenspunkte: 100,
    kampfstaerke: 90,
    ausdauer: 85,
    trefferquote: 75
)

print(mike.alter)   // Wird automatisch berechnet


print()
pause(0.3)
