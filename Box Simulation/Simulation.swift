//  Project: BOX SIMULATION
//  /Simulation.swift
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

// MARK: ╔ [ TASK #86 BOXER INSTANZEN ] ═╗
// MARK: ║    Erstellt zwei Boxer für    ║
// MARK: ║     die spätere Simulation    ║
// MARK: ╚═══════════════════════════════╝

let boxer1 = Boxer(
    vorname: "Dante",
    nachname: "Reign",
    alter: 29,
    nationalitaet: "Deutschland",
    lebenspunkte: 120,
    kampfstaerke: 18,
    ausdauer: 85,
    trefferquote: 72
)

let boxer2 = Boxer(
    vorname: "Kazuki",
    nachname: "Kage",
    alter: 27,
    nationalitaet: "Japan",
    lebenspunkte: 110,
    kampfstaerke: 20,
    ausdauer: 78,
    trefferquote: 69
)
