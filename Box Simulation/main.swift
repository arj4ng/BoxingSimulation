//  Project: BOX SIMULATION
//  /main.swift
//
//
//  Created by Arjang Khademi
//
/*
  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗
 ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝
 ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗
 ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║
 ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝
*/
import Foundation

    // MARK: ╔═══ [ BOX SIMULATION v0.1 ] ═══╗
    // MARK: ║          main.swift           ║
    // MARK: ╚═══════════════════════════════╝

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
    print("└─────────────────────────────────────────────┘\n")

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
        trefferquote: 72,
        weakness: .rechterSchlag
    )

    let boxerB = Boxer(
        vorname: "Kazuki",
        nachname: "Kage",
        alter: 27,
        nationalitaet: "Japan",
        lebenspunkte: 110,
        kampfstaerke: 20,
        ausdauer: 78,
        trefferquote: 69,
        weakness: .linkerSchlag
    )

    // BoxingRing-Instanzen
    let indoorRing = BoxingRing(
        name: "Champions Arena",
        land: "Deutschland",
        anzahlZuschauer: 15000,
        location: .halle,
        wetter: .sonnig,
        boxer1: boxer1,
        boxer2: boxer2
    )

    let outdoorRing = BoxingRing(
        name: "Desert Storm Arena",
        land: "Vereinigte Arabische Emirate",
        anzahlZuschauer: 32000,
        location: .aussenbereich,
        wetter: .bedeckt,
        boxer1: boxer1,
        boxer2: boxer2
    )

    // Erste Programmausgabe
    print("Guten Tag zum heutigen Kampf in der \(indoorRing.name)!")
    print("\(boxerA.vorname) \(boxerA.nachname) tritt an gegen \(boxerB.vorname) \(boxerB.nachname).")
    // Text für den Ort basierend auf der Location (Enum)
    let kampfOrtTextIntro = (indoorRing.location == .aussenbereich)
        ? "unter freiem Himmel"
        : "im Indoor-Bereich"

    print("Der Kampf findet \(kampfOrtTextIntro) statt.\n")
    pause(0.3)


    // MARK: ╔ [ TASK #88 ] ═══════════╗
    // MARK: ║   FAVORIT BESTIMMEN     ║
    // MARK: ╚═════════════════════════╝

    print("\n══════════[ #88 FAVORIT BESTIMMEN ]══════════\n")
    pause(0.3)

    // Gesamtwerte berechnen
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
        trefferquote: 75,
        weakness: .rechterSchlag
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
        trefferquote: 74,
        weakness: .rechterSchlag
    )

    // AUSGETAUSCHTER Ring (Kopie!)
    let ringMitNeuemBoxer = neuerBoxer(in: indoorRing, neuerBoxer: neuerGuy)

    print("Alter Boxer1 im Original-Ring war: \(indoorRing.boxer1.vorname)")
    print("Neuer Boxer1 im veränderten Ring ist: \(ringMitNeuemBoxer.boxer1.vorname)")


    // MARK: ╔═ [ Task #103 ] ═════════════╗
    // MARK: ║     KAMPFRUNDEN TESTEN      ║
    // MARK: ╚═════════════════════════════╝

    print("\n══════════[ TASK #103 ]══════════\n")

    let ring = BoxingRing(
        name: "Champions Arena",
        land: "Deutschland",
        anzahlZuschauer: 15000,
        location: .halle,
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

    print("Wetteransage für den Indoor-Ring:\n")
    indoorRing.wetterAnsage()
    pause(0.4)

    print("Wetteransage für den Outdoor-Ring:\n")
    outdoorRing.wetterAnsage()
    pause(0.4)



    // MARK: ╔═ [ Task #105 ] ═════════════╗
    // MARK: ║      LOCATION / STANDORT    ║
    // MARK: ╚═════════════════════════════╝

    print("\n══════════[ TASK #105 – LOCATION / STANDORT ]══════════\n")
    pause(0.3)

    // Grundinfos zum Kampf
    print("Guten Tag zum heutigen Kampf in der \(indoorRing.name)!")
    print("\(boxerA.vorname) \(boxerA.nachname) tritt an gegen \(boxerB.vorname) \(boxerB.nachname).")

    // Text, ob draußen oder drinnen – basiert auf Location-Enum
    let kampfOrtText = (indoorRing.location == .aussenbereich)
        ? "unter freiem Himmel"
        : "im Indoor-Bereich"

    print("Der Kampf findet \(kampfOrtText) statt.\n")
    pause(0.3)

    // rawValue des Standortes ausgeben (Beschreibung aus dem Enum)
    print("Standort-Beschreibung:")
    print(indoorRing.location.rawValue)
    pause(0.3)


    // MARK: ╔═ [ Task #106 ] ═════════════╗
    // MARK: ║      KAMPFVORBEREITUNG      ║
    // MARK: ╚═════════════════════════════╝

    print("\n══════════[ TASK #106 – KAMPFVORBEREITUNG ]══════════\n")

    pause(0.3)

    // Wir nutzen den bestehenden Indoor-Ring & die bereits erzeugten Boxer
    indoorRing.prepareFight()

    pause(0.3)


    // MARK: ╔═ [ Task #111 ] ═════════════╗
    // MARK: ║    GESAMTZAHL CHAMPIONS     ║
    // MARK: ╚═════════════════════════════╝

    print("\n══════════[ TASK #111 – GESAMTZAHL CHAMPIONS ]══════════\n")
    pause(0.3)

    // Aktuelle Gesamtzahl aller bisher erzeugten Boxer
    print("Aktuelle Gesamtanzahl aller Boxer-Instanzen: \(Boxer.gesamtAnzahl)\n")
    pause(0.3)

    // Ein paar zusätzliche Boxer nur für diese Aufgabe
    let bonusBoxer1 = Boxer(
        vorname: "Rico",
        nachname: "Thunder",
        alter: 24,
        nationalitaet: "Deutschland",
        lebenspunkte: 105,
        kampfstaerke: 17,
        ausdauer: 80,
        trefferquote: 70,
        weakness: .balance
    )

    let bonusBoxer2 = Boxer(
        vorname: "Luis",
        nachname: "Torres",
        alter: 31,
        nationalitaet: "Spanien",
        lebenspunkte: 115,
        kampfstaerke: 19,
        ausdauer: 82,
        trefferquote: 73,
        weakness: .rechterSchlag
    )

    print("Nach Erstellung von zwei weiteren Boxern…\n")
    pause(0.3)

    print("Neue Gesamtanzahl aller Boxer-Instanzen: \(Boxer.gesamtAnzahl)\n")
    pause(0.3)



    // MARK: ╔═ [ Task #112 ] ════════╗
    // MARK: ║         BOXKAMPF       ║
    // MARK: ╚════════════════════════╝
    print("\n╔══════════[ TASK #112 – BOXKAMPF ]══════════╗\n")
    pause(0.3)

    // Wir nutzen wieder den Indoor-Ring für den Kampf
    indoorRing.fight()
    print("\n╚══════════[ Ende #112 – BOXKAMPF ]══════════╝\n")
