//  Project: BOX SIMULATION
//  /BoxingRing.swift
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

// MARK: ╔═ [ TASK #96 Boxer und Boxring verbinden ] ══╗
// MARK: ║      Ring bekommt zwei Boxer zugewiesen     ║
// MARK: ╚═════════════════════════════════════════════╝

struct BoxingRing {
    let name: String
    let land: String
    let anzahlZuschauer: Int
    var location: Location      
    let wetter: Wetter
    var boxer1: Boxer
    var boxer2: Boxer
    
    // MARK: ╔═ [ TASK #98 Gemeinsames Training ] ═══╗
    // MARK: ║   Beide Boxer trainieren gemeinsam    ║
    // MARK: ╚═══════════════════════════════════════╝
    
    mutating func gemeinsamesTraining() {
        
        print("\n═══════════[ GEMEINSAMES TRAINING ]════════════")
        
        // Ausdauer zu gering?
        if boxer1.ausdauer < 10 || boxer2.ausdauer < 10 {
            print("❌ Training nicht möglich – ein Boxer hat zu wenig Ausdauer.\n")
            return
        }
        
        let bonus1 = boxer2.kampfstaerke * 0.10
        let bonus2 = boxer1.kampfstaerke * 0.10
        
        print("➕ \(boxer1.vorname) erhält +\(bonus1) Kampfkraft")
        print("➕ \(boxer2.vorname) erhält +\(bonus2) Kampfkraft")
        
        boxer1.kampfstaerke += bonus1
        boxer2.kampfstaerke += bonus2
        
        boxer1.ausdauer -= 10
        boxer2.ausdauer -= 10
        
        print("════════════════════════════════════════\n")
    }
    
    // MARK: ╔═ [ TASK #103 Kampfrunden ] ════╗
    // MARK: ║      Zufällige Rundenzahl      ║
    // MARK: ╚════════════════════════════════╝
    
    let rundenZahl: Int = Int.random(in: 1...4)
    
    func druckeRunden() {
        print("══════════════ [ KAMPFRUNDEN ] ══════════════")
        
        switch rundenZahl {
        case 1:
            print("→ Der Kampf endet heute nach einer Runde!")
        case 2:
            print("→ Der Kampf geht heute zwei Runden!")
        case 3:
            print("→ Heute wird drei Runden lang gekämpft!")
        case 4:
            print("→ Insgesamt gibt es heute vier Runden!")
        default:
            print("→ Fehler: Ungültige Rundenzahl.")
        }
        
        print("════════════════════════════════════════\n")
    }
    
    // MARK: ╔═ [ TASK #104 Wetterbedingungen ] ═══════════╗
    // MARK: ║     Wetteransage für Outdoor-Kämpfe         ║
    // MARK: ╚═════════════════════════════════════════════╝
    
    func wetterAnsage() {
        
        print("══════════════ [ WETTER ] ══════════════")
        
        switch wetter {
        case .sonnig:
            print("☀️  Das Wetter heute ist schön sonnig!")
        case .regnerisch:
            print("🌧️  Das Wetter ist heute regnerisch!")
        case .bedeckt:
            print("☁️  Der Himmel ist heute bedeckt!")
        }
        
        print("════════════════════════════════════════\n")
    }
    
    // MARK: ╔═ [ TASK #105 Location wechseln ] ══╗
    // MARK: ║     Standort des Rings anpassen    ║
    // MARK: ╚════════════════════════════════════╝
    
    mutating func aendereStandort(zu neuerStandort: Location) {
        print("📦 Der Ring \"\(name)\" wird verlegt …")
        print("   Neuer Standort: \(neuerStandort.rawValue)\n")
        location = neuerStandort
    }
    
    // MARK: ╔═ [ TASK #106 ] ══════════╗
    // MARK: ║     Kampfvorbereitung    ║
    // MARK: ╚══════════════════════════╝
    
    func prepareFight() {
        
        print("\n══════════[ #106 KAMPFVORBEREITUNG ]══════════\n")
        pause(0.3)
        
        // Begrüßung & Basisinfos
        print("Willkommen zum heutigen Boxkampf in der \(name)!")
        print("\(boxer1.vorname) \(boxer1.nachname) und \(boxer2.vorname) \(boxer2.nachname) machen sich bereit und wärmen sich auf.")
        pause(0.4)
        
        print("Die Stimmung kocht – \(anzahlZuschauer) Zuschauer füllen die Ränge in \(land).")
        pause(0.4)
        
        // Standort aus Enum
        let ortText = (location == .aussenbereich)
        ? "unter freiem Himmel"
        : "im Indoor-Bereich"
        
        print("Der Ring steht heute \(ortText).")
        pause(0.4)
        
        // Wetteransage (bereits vorhandene Methode)
        print("\nWetterlage vor dem Kampf:")
        wetterAnsage()
        pause(0.5)
        
        // Kurzes Training / Warm-up
        print("\nLetzte Aufwärmphase der Boxer:")
        
        print("\n→ \(boxer1.vorname) \(boxer1.nachname) macht sich warm:")
        boxer1.training()
        pause(0.4)
        
        print("\n→ \(boxer2.vorname) \(boxer2.nachname) macht sich warm:")
        boxer2.training()
        pause(0.4)
        
        // Kurze Beschreibung der beiden (Stats)
        print("\nAnalyse vor dem Kampf:")
        
        print("\n– \(boxer1.vorname) \(boxer1.nachname):")
        boxer1.description()
        pause(0.4)
        
        print("\n– \(boxer2.vorname) \(boxer2.nachname):")
        boxer2.description()
        pause(0.4)
        
        // Geplante Runden anzeigen
        print("\nDie Kampfrunden werden festgelegt…")
        druckeRunden()
        pause(0.4)
        
        print("Alles ist vorbereitet – der Kampf kann beginnen!\n")
    }
    
    // MARK: ╔═ [ TASK #112 ] ══════════╗
    // MARK: ║         BOXYKAMPF        ║
    // MARK: ╚══════════════════════════╝
    
    func fight() {

        print("\n══════════[ BOXKAMPF STARTET ]══════════\n")
        pause(0.5)

        // Lokale Werte, damit wir nicht die echten Boxerdaten kaputt machen
        var lp1 = boxer1.lebenspunkte
        var lp2 = boxer2.lebenspunkte
        var ausdauer1 = boxer1.ausdauer
        var ausdauer2 = boxer2.ausdauer

        print("🥊 \(boxer1.vorname) \(boxer1.nachname) tritt an gegen \(boxer2.vorname) \(boxer2.nachname)!")
        print("In der \(name) vor \(anzahlZuschauer) Zuschauern geht es los!\n")
        pause(0.8)

        // Erst die vorbereitungs-Show benutzen
        prepareFight()
        pause(0.8)

        print("\n──────────[ GONG! DER KAMPF BEGINNT ]──────────\n")
        pause(0.6)

        // Jede Runde einmal beide Boxer angreifen lassen
        for runde in 1...rundenZahl {
            print("──── Runde \(runde) ────")
            pause(0.4)

            // Angriff von Boxer 1
            if ausdauer1 > 0 && Bool.random() {
                let schaden = Int.random(in: 8...15)
                lp2 -= schaden
                ausdauer1 -= 5
                print("👊 \(boxer1.vorname) trifft \(boxer2.vorname) für \(schaden) Schaden.")
                print("   \(boxer2.vorname) hat jetzt noch \(lp2) Lebenspunkte.")
            } else {
                print("❌ \(boxer1.vorname) verfehlt oder ist zu erschöpft.")
            }

            pause(0.6)

            // Check: ist Boxer 2 schon K.O.?
            if lp2 <= 0 {
                print("\n💥 \(boxer2.vorname) geht zu Boden!")
                break
            }

            // Angriff von Boxer 2
            if ausdauer2 > 0 && Bool.random() {
                let schaden = Int.random(in: 8...15)
                lp1 -= schaden
                ausdauer2 -= 5
                print("👊 \(boxer2.vorname) kontert und trifft \(boxer1.vorname) für \(schaden) Schaden.")
                print("   \(boxer1.vorname) hat jetzt noch \(lp1) Lebenspunkte.")
            } else {
                print("❌ \(boxer2.vorname) verfehlt oder ist zu erschöpft.")
            }

            pause(0.6)

            if lp1 <= 0 {
                print("\n💥 \(boxer1.vorname) geht zu Boden!")
                break
            }

            print("────────────────────────────────────────\n")
            pause(0.6)
        }

        print("\n──────────[ KAMPFERGEBNIS ]──────────")

        if lp1 > lp2 {
            print("🏆 Sieger nach Punkten: \(boxer1.vorname) \(boxer1.nachname)!")
        } else if lp2 > lp1 {
            print("🏆 Sieger nach Punkten: \(boxer2.vorname) \(boxer2.nachname)!")
        } else {
            print("🤝 Unentschieden! Beide Kämpfer sind gleich stark.")
        }

        print("══════════════════════════════════════\n")
    }
    
    
}




