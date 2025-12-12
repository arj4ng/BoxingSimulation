//  Project: BOX SIMULATION
//  /Enums.swift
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

// MARK: ╔═ [ ENUM WETTER ] ═════════════════════════╗
// MARK: ║   Wetterbedingungen für Outdoor-Kämpfe    ║
// MARK: ╚═══════════════════════════════════════════╝

enum Wetter {
    case sonnig
    case regnerisch
    case bedeckt
}

// MARK: ╔══ [ TASK #105 Location Enum ] ════╗
// MARK: ║      Standort eines Boxrings      ║
// MARK: ╚═══════════════════════════════════╝

enum Location: String {
    case halle = "Dieser Ring befindet sich in einer kleinen, engen Halle. Die Atmosphäre hier ist schnell aufgeheizt!"
    case fitnessstudio = "Dieser Ring steht in einem modernen Fitnessstudio mit motivierender Musik."
    case aussenbereich = "Dieser Ring steht im Außenbereich – frische Luft, offener Himmel und viel Platz für Zuschauer."
}

// MARK: ╔═ [ ENUM WEAKNESS ] ═════════╗
// MARK: ║       BOXER-SCHWÄCHEN       ║
// MARK: ╚═════════════════════════════╝

enum Weakness: String {
    case linkerSchlag   = "Linker Schlag"
    case rechterSchlag  = "Rechter Schlag"
    case balance        = "Balance"
    case defense        = "Deckung"
    case kondition      = "Kondition"
}
