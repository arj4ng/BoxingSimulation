//  Project: BOX SIMULATION
//  /Boxer.swift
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

// MARK: ╔═ [ TASK #85 BOXER MODELL ] ═╗
// MARK: ║ Modelliert einen Boxer mit  ║
// MARK: ║ allen wichtigen Attributen. ║
// MARK: ╚═════════════════════════════╝
import Foundation

struct Boxer {
    
    // MARK: ─── Stammdaten ────────────────────────────────
    let vorname: String        // Vorname des Boxers
    let nachname: String       // Nachname des Boxers
    let alter: Int             // Alter in Jahren
    let nationalitaet: String  // Herkunft / Nationalität
    
    // MARK: ─── Kampf-Attribute ───────────────────────────
    var lebenspunkte: Int      // Lebenspunkte (K.O. bei 0)
    var kampfstaerke: Int      // Schaden pro Treffer
    var ausdauer: Int          // 0–100: Wie lange der Boxer durchhält
    var trefferquote: Int      // 0–100: Wie präzise der Boxer trifft
    
    // MARK: ─── Initializer ───────────────────────────────
    init(
        vorname: String,
        nachname: String,
        alter: Int,
        nationalitaet: String,
        lebenspunkte: Int,
        kampfstaerke: Int,
        ausdauer: Int,
        trefferquote: Int
    ) {
        self.vorname = vorname
        self.nachname = nachname
        self.alter = alter
        self.nationalitaet = nationalitaet
        self.lebenspunkte = lebenspunkte
        self.kampfstaerke = kampfstaerke
        self.ausdauer = ausdauer
        self.trefferquote = trefferquote
    }

    // MARK: ╔═ [ TASK #89 Initializer ] ══╗
    // MARK: ║       Geburtsdatum →        ║
    // MARK: ║      Alter berechnen        ║
    // MARK: ╚═════════════════════════════╝
    init(
        vorname: String,
        nachname: String,
        geburtsdatum: Date,          // Statt Alter → Geburtsdatum
        nationalitaet: String,
        lebenspunkte: Int,
        kampfstaerke: Int,
        ausdauer: Int,
        trefferquote: Int
    ) {
        self.vorname = vorname
        self.nachname = nachname
        self.nationalitaet = nationalitaet
        self.lebenspunkte = lebenspunkte
        self.kampfstaerke = kampfstaerke
        self.ausdauer = ausdauer
        self.trefferquote = trefferquote
        
        // ─── Altersberechnung (Jahre) ─────────────────────────────────────
        let heute = Date()
        let kalender = Calendar.current
        
        let jahre = kalender.dateComponents([.year], from: geburtsdatum, to: heute).year ?? 0
        
        self.alter = jahre      // Berechnetes Alter zuweisen
    }

}
