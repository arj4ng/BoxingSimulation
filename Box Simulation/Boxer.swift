//  Project: BOX SIMULATION
//  /Boxer.swift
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

// MARK: ╔═ [ TASK #85 BOXER MODELL ] ═╗
// MARK: ║ Modelliert einen Boxer mit  ║
// MARK: ║ allen wichtigen Attributen. ║
// MARK: ╚═════════════════════════════╝

import Foundation

struct Boxer {
    
    // MARK: ╔═ [ Stammdaten ] ═══════╗
    // MARK: ║      struct boxer      ║
    // MARK: ╚════════════════════════╝
    
    let vorname: String        // Vorname des Boxers
    let nachname: String       // Nachname des Boxers
    var alter: Int             // Alter in Jahren (muss var sein für Geburtstag)
    let nationalitaet: String  // Herkunft / Nationalität
    
    
    // MARK: ╔═ [ Kampf-Attribute ] ══════╗
    // MARK: ║      mit Ausrufen          ║
    // MARK: ╚════════════════════════════╝

    var lebenspunkte: Int {      // Lebenspunkte (K.O. bei 0)
        didSet {
            if lebenspunkte < oldValue {
                print("AUA! 😫  \(vorname) verliert Lebenspunkte!")
            }
        }
    }

    var kampfstaerke: Double {      // Schaden pro Treffer
        didSet {
            if kampfstaerke > oldValue {
                print("🔥  \(vorname) wird stärker!")
            }
        }
    }

    var ausdauer: Int {          // 0–100: Durchhaltevermögen
        didSet {
            if ausdauer < oldValue {
                print("Puhh! 😵  \(vorname) wird müde...")
            } else if ausdauer > oldValue {
                print("Aaah! 😌  \(vorname) erholt sich!")
            }
        }
    }

    var trefferquote: Int {      // 0–100: Trefferpräzision
        didSet {
            if trefferquote > oldValue {
                print("🎯  \(vorname) trifft jetzt präziser!")
            }
        }
    }
    

    // MARK: ╔═ [ Geheime Schwäche ] ════╗
    // MARK: ║      private let          ║
    // MARK: ╚═══════════════════════════╝
    
    private let weakness: Weakness   // Schwäche ist nur im Struct sichtbar
    
    // Zählt, wie viele Boxer-Instanzen insgesamt erstellt wurden
    static var gesamtAnzahl = 0      // aus Task #111
    
    // MARK: ─── Initializer #1 (Alter direkt) ─────────────
    init(
        vorname: String,
        nachname: String,
        alter: Int,
        nationalitaet: String,
        lebenspunkte: Int,
        kampfstaerke: Int,
        ausdauer: Int,
        trefferquote: Int,
        weakness: Weakness
    ) {
        self.vorname = vorname
        self.nachname = nachname
        self.alter = alter
        self.nationalitaet = nationalitaet
        self.lebenspunkte = lebenspunkte
        self.kampfstaerke = Double(kampfstaerke)
        self.ausdauer = ausdauer
        self.trefferquote = trefferquote
        self.weakness = weakness
        
        Boxer.gesamtAnzahl += 1   // ⬅️ Task 111: Zähler hoch
    }
    
    // MARK: ╔═ [ TASK #89 Initializer ] ══╗
    // MARK: ║       Geburtsdatum →        ║
    // MARK: ║      Alter berechnen        ║
    // MARK: ╚═════════════════════════════╝
    
    init(
        vorname: String,
        nachname: String,
        geburtsdatum: Date,
        nationalitaet: String,
        lebenspunkte: Int,
        kampfstaerke: Int,
        ausdauer: Int,
        trefferquote: Int,
        weakness: Weakness
    ) {
        self.vorname = vorname
        self.nachname = nachname
        self.nationalitaet = nationalitaet
        self.lebenspunkte = lebenspunkte
        self.kampfstaerke = Double(kampfstaerke)
        self.ausdauer = ausdauer
        self.trefferquote = trefferquote
        self.weakness = weakness
        Boxer.gesamtAnzahl += 1

        
        // Alter aus Geburtsdatum berechnen
        let calendar = Calendar.current
        let now = Date()
        let components = calendar.dateComponents([.year], from: geburtsdatum, to: now)
        self.alter = components.year ?? 0
    }
    
    // MARK: ╔═ [ TASK #92 Methoden ] ═══════════════╗
    // MARK: ║  Beschreibung & Geburtstag des Boxers ║
    // MARK: ╚═══════════════════════════════════════╝
    
    /// Gibt eine kurze Beschreibung des Boxers aus.
    func description() {
        print("\(vorname) \(nachname) (\(alter))")
    }
    
    /// „Simulierter“ Geburtstag des Boxers.
    /// (Wir geben nur den Text aus, statt wirklich das Alter zu verändern.)
    func geburtstag() {
        let neuesAlter = alter + 1
        print("🎉 \(vorname) hat Geburtstag! Er wäre jetzt \(neuesAlter).")
    }
    
    // MARK: ╔═ [ TASK #93 Trainingsmethoden ] ═════════════╗
    // MARK: ║  Training & Regeneration für den Boxer       ║
    // MARK: ╚══════════════════════════════════════════════╝

    func training() {
        print("\n───[ TRAINING ]────────────────────────────")
        
        if ausdauer < 10 {
            print("⚠️  \(vorname) hat zu wenig Ausdauer (\(ausdauer)) für ein Training.")
            print("──────────────────────────────────────────\n")
            return
        
        }
        
        print("🏋️‍♂️  \(vorname) absolviert eine harte Trainingseinheit ...")
        print("➕ Würde Kampfkraft erhöhen: +10")
        print("➖ Würde Ausdauer reduzieren: -10")
        print("──────────────────────────────────────────\n")
    }
    
    // MARK: ╔═ [ TASK #110 Weakness ausgeben ] ════════════╗
    // MARK: ║      Geheime Schwäche „entlocken“            ║
    // MARK: ╚══════════════════════════════════════════════╝
    
    func zeigeWeakness() {
        print("Die Schwäche des Boxers \(vorname) \(nachname) ist: \(weakness.rawValue)")
    }
    
    
    
}
