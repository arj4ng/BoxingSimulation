//  Project: BOX SIMULATION
//  /BoxingRing.swift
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

import Foundation

// MARK: ╔═ [ TASK #96 Boxer und Boxring verbinden ] ═╗
// MARK: ║      Ring bekommt zwei Boxer zugewiesen     ║
// MARK: ╚═════════════════════════════════════════════╝

struct BoxingRing {
    let name: String
    let land: String
    let anzahlZuschauer: Int
    let outdoor: Bool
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
}



