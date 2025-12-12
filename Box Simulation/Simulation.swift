//  Project: BOX SIMULATION
//  /Simulation.swift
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

// MARK: ╔ [ TASK #86 BOXER INSTANZEN ] ═╗
// MARK: ║    Erstellt zwei Boxer für    ║
// MARK: ║     die spätere Simulation    ║
// MARK: ╚═══════════════════════════════╝

let boxer1 = Boxer(
    vorname: "Boris",
    nachname: "Boxmeister",
    alter: 29,
    nationalitaet: "Deutschland",
    lebenspunkte: 100,
    kampfstaerke: 15,
    ausdauer: 80,
    trefferquote: 75,
    weakness: .linkerSchlag
)

let boxer2 = Boxer(
    vorname: "Kazuki",
    nachname: "Kage",
    alter: 27,
    nationalitaet: "Japan",
    lebenspunkte: 110,
    kampfstaerke: 20,
    ausdauer: 78,
    trefferquote: 69,
    weakness: .rechterSchlag
)
