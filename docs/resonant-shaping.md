---
shaping: true
---

# Resonant — Five-hour demo shaping

## Requirements (R)

| ID | Requirement | Status |
|---|---|---|
| R0 | Demonstrate that explicit human taste can become reusable guidance for an AI agent | Core goal |
| R1 | The demo must run as a native SwiftUI macOS app | Must-have |
| R2 | A person can collect reference images for one aesthetic, annotate them, and say what each contributes | Must-have |
| R3 | Compilation produces structured, inspectable aesthetic guidance rather than a loose prompt | Must-have |
| R4 | One App Intent exposes compilation outside the app | Must-have |
| R5 | The demo remains local, deterministic, and usable without a network service | Must-have |
| R6 | Every implementation slice ends in visible UI that can be demonstrated independently | Must-have |
| R7 | Arbitrary-file import, machine observations, search, durable filesystem storage, CLI output, and production agent integration are part of the later product | Out |

## A: Golden-path aesthetic compiler

| Part | Mechanism | Flag |
|---|---|:---:|
| A1 | Seed one named aesthetic with three representative references while allowing additional images from the Mac file picker | |
| A2 | SwiftUI composer lets the user annotate evidence and choose one or more Typography, Colour, or Spacing contributions | |
| A3 | Shared deterministic compiler turns selected evidence into principles, tokens, avoidances, and traceable evidence | |
| A4 | Result screen presents compiled guidance and supports copying it | |
| A5 | `CompileAestheticIntent` invokes the same compiler for the bundled Quiet Archive aesthetic | |

## Fit Check: R × A

| Req | Requirement | Status | A |
|---|---|---|:---:|
| R0 | Demonstrate that explicit human taste can become reusable guidance for an AI agent | Core goal | ✅ |
| R1 | The demo must run as a native SwiftUI macOS app | Must-have | ✅ |
| R2 | A person can collect reference images for one aesthetic, annotate them, and say what each contributes | Must-have | ✅ |
| R3 | Compilation produces structured, inspectable aesthetic guidance rather than a loose prompt | Must-have | ✅ |
| R4 | One App Intent exposes compilation outside the app | Must-have | ✅ |
| R5 | The demo remains local, deterministic, and usable without a network service | Must-have | ✅ |
| R6 | Every implementation slice ends in visible UI that can be demonstrated independently | Must-have | ✅ |
| R7 | Arbitrary-file import, machine observations, search, durable filesystem storage, CLI output, and production agent integration are part of the later product | Out | ✅ |

## Detail A: Affordances

### UI affordances

| ID | Place | Affordance | Wires out |
|---|---|---|---|
| U1 | Library | Aesthetic title, intent, and evidence count | U2, U3 |
| U2 | Library | Mac file picker plus reference cards with editable annotations and contribution toggles | N1 |
| U3 | Library | Compile button | N2 |
| U4 | Compiled result | Principles, tokens, avoidances, and evidence | U5 |
| U5 | Compiled result | Copy guidance button | N3 |

### Non-UI affordances

| ID | Affordance | Wires out |
|---|---|---|
| N1 | In-memory image, annotation, role, and selection state over seeded and collected references | N2 |
| N2 | Deterministic `AestheticCompiler` | U4, N4 |
| N3 | System pasteboard | — |
| N4 | `CompileAestheticIntent` and App Shortcut phrase | N2 |

```mermaid
flowchart LR
  subgraph Library
    U1["U1 Aesthetic summary"] --> U2["U2 Evidence cards"]
    U2 --> N1["N1 Selection state"]
    U3["U3 Compile"] --> N2["N2 AestheticCompiler"]
    N1 --> N2
  end
  subgraph Result
    N2 --> U4["U4 Compiled guidance"] --> U5["U5 Copy"] --> N3["N3 Pasteboard"]
  end
  subgraph Shortcuts
    N4["N4 App Intent"] --> N2
  end
```

## Unsolved after the demo

- Canonical filesystem schemas and mutation rules.
- Real import/observation pipeline and revision invalidation.
- QMD/SQLite search split and CLI/skill packaging.
- How App Intents select among durable user-created aesthetics.
