<div align="center">

# 🥊 Boxing Simulation

### Swift Domain Modeling & Randomized Sports Simulation

A native macOS command-line application featuring structured boxer models,
training mechanics, configurable boxing arenas and randomized
round-based match simulations.

<br>

![Swift](https://img.shields.io/badge/Swift-FA7343?style=for-the-badge&logo=swift&logoColor=white)
![macOS](https://img.shields.io/badge/macOS-181717?style=for-the-badge&logo=apple&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-147EFB?style=for-the-badge&logo=xcode&logoColor=white)
![Simulation](https://img.shields.io/badge/Simulation-C62828?style=for-the-badge)

![Swift](https://img.shields.io/badge/Language_Mode-Swift_5-FA7343?style=flat-square)
![Platform](https://img.shields.io/badge/macOS-14.5+-181717?style=flat-square)
![Architecture](https://img.shields.io/badge/Architecture-Value_Types-C9A227?style=flat-square)
![Dependencies](https://img.shields.io/badge/External_Dependencies-None-2EA44F?style=flat-square)

<br>

[Overview](#overview) ·
[Features](#features) ·
[Architecture](#architecture) ·
[Simulation Engine](#simulation-engine) ·
[Swift Concepts](#swift-concepts) ·
[Getting Started](#getting-started)

</div>

---

## Overview

**Boxing Simulation**, originally named **Box Simulation**, is a
Swift command-line project developed in December 2025 during my
mobile application development training at Syntax Institut.

The project explores structured domain modeling through a fictional
boxing environment, combining custom data types, enumerations,
property observers, encapsulation, value semantics and randomized
simulation logic.

It represents a transition from procedural programming toward
model-driven application development using Swift's native
value-type system.

<div align="center">

| Match Participants | Possible Rounds | Arena Types | Weather Conditions |
|:---:|:---:|:---:|:---:|
| **2** | **1–4** | **3** | **3** |

</div>

---

## Features

<table>
<tr>
<td width="50%" valign="top">

### 🥊 Boxer Modeling

- Custom Boxer struct
- Personal and athletic attributes
- Health and stamina properties
- Strength and accuracy attributes
- Encapsulated weakness information
- Multiple initializers

</td>
<td width="50%" valign="top">

### 🏟️ Arena Management

- Custom BoxingRing struct
- Configurable arena locations
- Indoor and outdoor environments
- Spectator capacity information
- Weather announcements
- Arena relocation method

</td>
</tr>
<tr>
<td valign="top">

### 🏋️ Training Mechanics

- Individual training demonstrations
- Shared training sessions
- Stamina eligibility checks
- Strength bonuses
- Mutable athlete attributes
- Property observer feedback

</td>
<td valign="top">

### 🏆 Match Simulation

- Randomized round count
- Sequential turn-based attacks
- Random hit outcomes
- Random damage values
- Stamina consumption
- Knockout checks and result calculation

</td>
</tr>
<tr>
<td valign="top">

### 🧬 Value Semantics

- Struct-based data modeling
- Independent arena copies
- Boxer replacement through copying
- Mutating methods
- Local simulation state
- Preservation of original fighter attributes

</td>
<td valign="top">

### 🎙️ Console Presentation

- Structured match announcements
- Fighter introductions
- Pre-match preparation sequence
- Timed output transitions
- Unicode formatting
- Round-by-round commentary

</td>
</tr>
</table>

---

## Architecture

The project separates domain models, enumerations, sample data
and application execution into dedicated Swift source files.

```mermaid
flowchart TD
    MAIN["main.swift<br/>Application Entry Point"]
    DATA["Simulation.swift<br/>Sample Boxer Instances"]
    BOXER["Boxer.swift<br/>Athlete Domain Model"]
    RING["BoxingRing.swift<br/>Arena & Match Logic"]
    ENUMS["Enums.swift<br/>Domain Enumerations"]
    OUTPUT["Console Output"]

    MAIN --> DATA
    MAIN --> BOXER
    MAIN --> RING
    DATA --> BOXER
    RING --> BOXER
    BOXER --> ENUMS
    RING --> ENUMS
    MAIN --> OUTPUT
    RING --> OUTPUT
    BOXER --> OUTPUT
```

### Component Responsibilities

| Component | Responsibility |
|---|---|
| Boxer | Athlete identity, attributes, initializers and behavior |
| BoxingRing | Arena configuration, training and match simulation |
| Enums | Weather, location and weakness definitions |
| Simulation | Predefined boxer instances |
| Main | Sequential feature demonstrations and application execution |

The architecture uses Swift structs and standalone functions.
It does not rely on class inheritance, external frameworks
or a graphical presentation layer.

---

## Domain Model

```mermaid
classDiagram
    class Boxer {
        +String vorname
        +String nachname
        +Int alter
        +String nationalitaet
        +Int lebenspunkte
        +Double kampfstaerke
        +Int ausdauer
        +Int trefferquote
        -Weakness weakness
        +description()
        +geburtstag()
        +training()
        +zeigeWeakness()
    }

    class BoxingRing {
        +String name
        +String land
        +Int anzahlZuschauer
        +Location location
        +Wetter wetter
        +Boxer boxer1
        +Boxer boxer2
        +Int rundenZahl
        +gemeinsamesTraining()
        +druckeRunden()
        +wetterAnsage()
        +aendereStandort()
        +prepareFight()
        +fight()
    }

    class Weakness {
        <<enumeration>>
        linkerSchlag
        rechterSchlag
        balance
        defense
        kondition
    }

    class Location {
        <<enumeration>>
        halle
        fitnessstudio
        aussenbereich
    }

    class Wetter {
        <<enumeration>>
        sonnig
        regnerisch
        bedeckt
    }

    BoxingRing *-- "2" Boxer
    Boxer --> Weakness
    BoxingRing --> Location
    BoxingRing --> Wetter
```

### Boxer Attributes

| Attribute | Swift Type | Purpose |
|---|---|---|
| First name | String | Fighter identity |
| Last name | String | Fighter identity |
| Age | Int | Athlete age |
| Nationality | String | Athlete background |
| Health points | Int | Match health |
| Strength | Double | Training and comparison attribute |
| Stamina | Int | Training and match endurance |
| Accuracy | Int | Fighter comparison attribute |
| Weakness | Weakness | Encapsulated domain characteristic |

Strength, accuracy and weakness are modeled attributes, but
they do not currently influence the randomized attack algorithm.

---

## Simulation Engine

The match simulation uses a randomized round count and local
copies of the fighters' health and stamina values.

```mermaid
flowchart TD
    A["Initialize Local Match State"]
    B["Prepare Fighters & Arena"]
    C["Begin Round"]
    D["Evaluate First Fighter Attack"]
    E{"Second Fighter Knocked Out?"}
    F["Evaluate Second Fighter Attack"]
    G{"First Fighter Knocked Out?"}
    H{"More Rounds?"}
    I["Compare Remaining Health"]
    J["Announce Winner or Draw"]

    A --> B --> C --> D --> E
    E -->|Yes| I
    E -->|No| F --> G
    G -->|Yes| I
    G -->|No| H
    H -->|Yes| C
    H -->|No| I
    I --> J
```

### Simulation Parameters

| Parameter | Implementation |
|---|---|
| Round count | Random integer from 1 to 4 |
| Hit decision | Random Boolean |
| Damage | Random integer from 8 to 15 |
| Stamina cost | 5 points per successful attack |
| Attack eligibility | Remaining stamina greater than zero |
| Knockout condition | Health at or below zero |
| Result calculation | Comparison of remaining health |
| State persistence | None; match values remain local |

Each arena receives its randomized round count during initialization.

The simulation is intentionally simplified and does not attempt
to reproduce professional boxing rules or realistic athletic performance.

---

## Training System

The shared training method demonstrates mutable struct behavior.

Before training begins, both fighters must have at least
10 stamina points.

Each fighter receives a strength bonus equal to 10% of the
other fighter's strength, and both lose 10 stamina points.

```swift
let bonus1 = boxer2.kampfstaerke * 0.10
let bonus2 = boxer1.kampfstaerke * 0.10

boxer1.kampfstaerke += bonus1
boxer2.kampfstaerke += bonus2

boxer1.ausdauer -= 10
boxer2.ausdauer -= 10
```

### Training Behavior

| Method | Behavior |
|---|---|
| Individual training | Displays hypothetical training effects |
| Shared training | Modifies strength and stamina |
| Birthday demonstration | Displays the next age without modifying it |
| Fighter description | Displays name and age |

The distinction between informational methods and mutating
methods demonstrates how Swift controls changes to value types.

---

## Property Observers

The Boxer model uses `didSet` property observers to react
to changes in selected attributes.

```swift
var kampfstaerke: Double {
    didSet {
        if kampfstaerke > oldValue {
            print("🔥 \(vorname) wird stärker!")
        }
    }
}
```

| Observed Property | Trigger |
|---|---|
| Health | Decrease in health points |
| Strength | Increase in strength |
| Stamina | Increase or decrease in stamina |
| Accuracy | Increase in accuracy |

These observers produce console feedback when the corresponding
stored properties change.

The match simulation uses separate local variables, so changes
during a match do not trigger the original Boxer property observers.

---

## Value Semantics

One of the central learning objectives is understanding
Swift's value-type behavior.

Both `Boxer` and `BoxingRing` are implemented as structs.

The application demonstrates copying an arena and replacing
one fighter without modifying the original arena.

```swift
func neuerBoxer(
    in ring: BoxingRing,
    neuerBoxer: Boxer
) -> BoxingRing {
    var kopie = ring
    kopie.boxer1 = neuerBoxer
    return kopie
}
```

```mermaid
flowchart TD
    A["Original BoxingRing"]
    B["Independent Struct Copy"]
    C["Replace First Boxer"]
    D["Modified BoxingRing"]
    E["Original Ring Remains Unchanged"]

    A --> B --> C --> D
    A --> E
```

This demonstrates the distinction between copying a value
and sharing a reference to an existing object.

---

## Enumerations & Encapsulation

Swift enumerations define valid values for specific
domain characteristics.

| Enumeration | Supported Values |
|---|---|
| Wetter | Sunny, rainy, cloudy |
| Location | Hall, fitness studio, outdoor area |
| Weakness | Left punch, right punch, balance, defense, stamina |

The location and weakness enumerations use String raw values
to provide human-readable descriptions.

The Boxer's weakness is declared using private access control:

```swift
private let weakness: Weakness
```

A dedicated method provides controlled access to its description.

This demonstrates language-level encapsulation, rather than
security or confidentiality protection.

---

## Initializers & Date Processing

The Boxer struct supports two initialization approaches:

- Direct initialization using an integer age.
- Initialization using a birth date.

The date-based initializer calculates the current age using
Foundation's Calendar API.

```swift
let calendar = Calendar.current
let now = Date()

let components = calendar.dateComponents(
    [.year],
    from: geburtsdatum,
    to: now
)

self.alter = components.year ?? 0
```

A static property also counts explicit Boxer initializations.

Struct copies do not increment this counter, so it represents
initializer calls rather than the number of currently existing values.

---

## Sample Simulation Data

The final match uses the following predefined fighters.

| Attribute | Boris Boxmeister | Kazuki Kage |
|---|---:|---:|
| Age | 29 | 27 |
| Health | 100 | 110 |
| Strength | 15 | 20 |
| Stamina | 80 | 78 |
| Accuracy | 75 | 69 |

### Arena Configuration

| Arena | Country | Spectators | Environment |
|---|---|---:|---|
| Champions Arena | Germany | 15,000 | Indoor |
| Desert Storm Arena | United Arab Emirates | 32,000 | Outdoor |

The program also creates additional example fighters for
initializer, comparison and static-property demonstrations.

---

## Console Presentation

The application presents its demonstrations using structured
terminal output, timed transitions and Unicode formatting.

Illustrative excerpt:

```text
══════════[ BOXKAMPF STARTET ]══════════

🥊 Boris Boxmeister tritt an gegen Kazuki Kage!
In der Champions Arena vor 15000 Zuschauern geht es los!

──────────[ GONG! DER KAMPF BEGINNT ]──────────

──── Runde 1 ────

──────────[ KAMPFERGEBNIS ]──────────
```

Actual match results vary between executions because
the simulation uses randomized values.

The original console interface and source comments
are primarily written in German.

---

## Swift Concepts

| Concept | Application |
|---|---|
| Structs | Boxer and BoxingRing domain models |
| Value semantics | Independent arena and fighter copies |
| Stored properties | Athlete and arena attributes |
| Property observers | Reactive console feedback |
| Custom initializers | Multiple boxer construction methods |
| Mutating methods | Training and arena relocation |
| Access control | Private weakness property |
| Static properties | Initialization counter |
| Enumerations | Weather, location and weaknesses |
| Raw values | Human-readable descriptions |
| Switch statements | Weather and round announcements |
| Composition | BoxingRing containing two Boxer values |
| DateFormatter | Birth date parsing |
| Calendar | Age calculation |
| Optional handling | Date component fallback |
| Randomization | Round count and attack outcomes |
| Control flow | Match execution and result calculation |
| String interpolation | Console presentation |

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Swift | Domain models and simulation logic |
| Foundation | Date processing and system utilities |
| Xcode | Development and build environment |
| macOS SDK | Native command-line execution |
| Git | Incremental development history |

### Build Configuration

| Setting | Value |
|---|---|
| Platform | macOS |
| Deployment target | macOS 14.5 |
| Swift language mode | 5.0 |
| Application type | Command-line executable |
| External dependencies | None |

---

## Project Structure

```text
BoxingSimulation/
│
├── Box Simulation/
│   ├── Boxer.swift
│   ├── BoxingRing.swift
│   ├── Enums.swift
│   ├── Simulation.swift
│   └── main.swift
│
├── Box Simulation.xcodeproj/
│   ├── project.pbxproj
│   └── project.xcworkspace/
│
├── .gitignore
└── README.md
```

### Source Responsibilities

| File | Description |
|---|---|
| Boxer.swift | Fighter model, properties, observers and initializers |
| BoxingRing.swift | Arena model, shared training and match execution |
| Enums.swift | Strongly typed domain characteristics |
| Simulation.swift | Predefined fighter instances |
| main.swift | Application entry point and feature demonstrations |

---

## Getting Started

### Requirements

- macOS 14.5 or newer
- Xcode or Swift command-line tools
- Compatible Swift compiler

### Clone the Repository

```bash
git clone https://github.com/arj4ng/BoxingSimulation.git
cd BoxingSimulation
```

### Run with Xcode

```bash
open "Box Simulation.xcodeproj"
```

Select the command-line target and press **Command + R**.

The application executes its demonstrations automatically
and displays the results in the Xcode debug console.

### Run from Terminal

```bash
swiftc "Box Simulation/"*.swift -o BoxingSimulation
./BoxingSimulation
```

No external packages, API keys or additional services are required.

---

## Development Progression

This project represents the third stage of my foundational
Swift development exercises.

| Project | Primary Learning Focus |
|---|---|
| [Bank Security](https://github.com/arj4ng/Bank-Security) | Data types, arithmetic and string processing |
| [Syntax Theme Park](https://github.com/arj4ng/SyntaxThemePark) | Functions, control flow and interactive simulations |
| **Boxing Simulation** | Domain modeling, structs, enumerations and value semantics |

The original Git history is preserved to document
the incremental development process.

---

## Potential Improvements

- Separate simulation logic from console presentation.
- Incorporate strength and accuracy into attack calculations.
- Introduce configurable match rules and fighter statistics.
- Validate health, stamina and accuracy ranges.
- Distinguish knockout results from points-based decisions.
- Introduce deterministic random generators for testing.
- Improve consistency between fighter introductions and match participants.
- Replace force-unwrapped date parsing with safe optional handling.
- Return structured match results instead of printing directly.
- Introduce automated unit tests.
- Develop a graphical SwiftUI interface.

---

## Project Scope

Boxing Simulation is an educational software project
developed during my mobile application development training
at Syntax Institut.

Its primary focus is Swift language features, domain modeling,
value semantics and randomized application logic.

It is not a realistic sports prediction engine or a complete
boxing game. Match rules and athletic statistics are simplified
for educational purposes.

---

<div align="center">

## Author

**Arjang Khademi**

Software Developer · UI/UX Design · Creative Technology

[![GitHub](https://img.shields.io/badge/GitHub-arj4ng-181717?style=for-the-badge&logo=github)](https://github.com/arj4ng)

<br>

*Built with Swift. Exploring the power of value types.*

</div>
