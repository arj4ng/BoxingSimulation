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

// MARK: ╔═ [ TASK #96 Boxer und Boxring verbinden ] ══╗
// MARK: ║         Ring bekommt zwei Boxer dazu        ║
// MARK: ╚═════════════════════════════════════════════╝

struct BoxingRing {
    let name: String
    let land: String
    let anzahlZuschauer: Int
    let outdoor: Bool
    var boxer1: Boxer
    var boxer2: Boxer

    // TASK #98 — Gemeinsames Training
    mutating func gemeinsamesTraining() {
        if boxer1.ausdauer < 10 || boxer2.ausdauer < 10 {
            print("❌ Gemeinsames Training nicht möglich – ein Boxer hat zu wenig Ausdauer.")
            return
        }

        let bonus1 = boxer2.kampfstaerke * 0.10
        let bonus2 = boxer1.kampfstaerke * 0.10
        
        boxer1.kampfstaerke += bonus1
        boxer2.kampfstaerke += bonus2

        boxer1.ausdauer -= 10
        boxer2.ausdauer -= 10
    }
}

