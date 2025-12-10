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
    outdoor: false,
    wetter: .bedeckt,
    boxer1: boxerA,
    boxer2: boxerB
)

let outdoorRing = BoxingRing(
    name: "Desert Storm Arena",
    land: "VAE",
    anzahlZuschauer: 32000,
    outdoor: true,
    wetter: .sonnig,
    boxer1: boxerA,
    boxer2: boxerB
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

/// Gesamtwerte berechnen
let lpA = Double(boxerA.lebenspunkte)
let ksA = boxerA.kampfstaerke
let auA = boxerA.ausdauer
let tqA = Double(boxerA.trefferquote)
let gesamtA = lpA + ksA + Double(auA) + tqA

let lpB = Double(boxerB.lebenspunkte)
let ksB = boxerB.kampfstaerke
let auB = boxerB.ausdauer
let tqB = Double(boxerB.trefferquote)
let gesamtB = lpB + ksB + Double(auB) + tqB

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


// MARK: ╔═ [ TASK #94 ] ═════════╗
// MARK: ║     METHODEN TEST      ║
// MARK: ╚════════════════════════╝

print("\n══════════[ #94 METHODEN TESTEN ]══════════\n")
pause(0.3)

print("┌───────────── Methoden-Test ─────────────┐")
print("│ Alle Methoden werden einmal ausgeführt… │")
print("└─────────────────────────────────────────┘\n")

// Boxer-Beschreibung
print("→ description() von boxer1:")
boxer1.description()
pause(0.4)

print("→ description() von boxer2:")
boxer2.description()
pause(0.4)


// Geburtstag (Simulation, kein echter Wert)
print("\n→ geburtstag() von boxer1:")
boxer1.geburtstag()
pause(0.4)

print("\n→ geburtstag() von boxer2:")
boxer2.geburtstag()
pause(0.4)


// Training
print("\n→ training() von boxer1:")
boxer1.training()
pause(0.4)

print("\n→ training() von boxer2:")
boxer2.training()
pause(0.4)

print("\n══════════[ ENDE TASK #94 ]══════════\n")


// MARK: ╔═ [ Task #97 ] ═══════════════════════════╗
// MARK: ║ Erzeugt eine veränderte BoxingRing-Kopie ║
// MARK: ╚══════════════════════════════════════════╝

func neuerBoxer(in ring: BoxingRing, neuerBoxer: Boxer) -> BoxingRing {
    var kopie = ring
    kopie.boxer1 = neuerBoxer
    return kopie
}


print("\n══════════[ #97 BOXER AUSTAUSCHEN ]══════════\n")

// Beispiel: Neuer Boxer, der den alten boxer1 ersetzt
let neuerGuy = Boxer(
    vorname: "Ares",
    nachname: "Black",
    alter: 30,
    nationalitaet: "Griechenland",
    lebenspunkte: 130,
    kampfstaerke: 22,
    ausdauer: 90,
    trefferquote: 74
)

// AUSGETAUSCHTER Ring (Kopie!)
let ringMitNeuemBoxer = neuerBoxer(in: indoorRing, neuerBoxer: neuerGuy)

print("Alter Boxer1 im Original-Ring war: \(indoorRing.boxer1.vorname)")
print("Neuer Boxer1 im veränderten Ring ist: \(ringMitNeuemBoxer.boxer1.vorname)")

print("\n══════════[ ENDE TASK #97 ]══════════\n")



// MARK: ╔═ [ Task #103 ] ═════════════╗
// MARK: ║     KAMPFRUNDEN TESTEN      ║
// MARK: ╚═════════════════════════════╝
print("\n══════════[ TASK #103 ]══════════\n")

let ring = BoxingRing(
    name: "Champions Arena",
    land: "Deutschland",
    anzahlZuschauer: 15000,
    outdoor: false,
    wetter: .bedeckt,
    boxer1: boxer1,
    boxer2: boxer2
)

// Gemeinsames Training (Task #98)
var ringTraining = ring
ringTraining.gemeinsamesTraining()

// Kampfrunden ausgeben (Task #103)
ringTraining.druckeRunden()


// MARK: ╔═ [ Task #104 ] ═════════════╗
// MARK: ║       WETTER TESTEN         ║
// MARK: ╚═════════════════════════════╝

print("\n══════════[ TASK #104 ]══════════\n")
pause(0.3)

print("Wetteransage für den Indoor-Ring:")
indoorRing.wetterAnsage()
pause(0.4)

print("Wetteransage für den Outdoor-Ring:")
outdoorRing.wetterAnsage()
pause(0.4)

print("\n══════════[ ENDE TASK #104 ]══════════\n")
