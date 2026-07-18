---
shaping: true
---

# Resonant — Five-hour demo shaping

## Requirements (R)

| ID | Requirement | Status |
|---|---|---|
| R0 | Demonstrate that explicit human taste can become reusable guidance for an AI agent | Core goal |
| R1 | 🟡 The demo must run as a native SwiftUI macOS app | Must-have |
| R2 | A person can intentionally choose evidence and say what each reference contributes | Must-have |
| R3 | Compilation produces structured, inspectable aesthetic guidance rather than a loose prompt | Must-have |
| R4 | One App Intent exposes compilation outside the app | Must-have |
| R5 | The demo remains local, deterministic, and usable without a network service | Must-have |
| R6 | The central workflow is polished enough to explain and demonstrate within five hours | Must-have |
| R7 | 🟡 A repo-local Resonant skill lets the user name an aesthetic and fetches its latest guidance from the app on every invocation | Must-have |
| R8 | 🟡 Revision history, machine observations, search, CLI output, and plugin distribution are part of the later product | Out |

## A: Golden-path aesthetic compiler

| Part | Mechanism | Flag |
|---|---|:---:|
| A1 | Bundle three representative references with titles, visual treatments, human annotations, and contribution roles | |
| A2 | SwiftUI library lets the user include evidence and choose its Typography, Colour, or Spacing contribution | |
| A3 | Shared deterministic compiler turns selected evidence into principles, tokens, avoidances, and traceable evidence | |
| A4 | Result screen presents compiled guidance and supports copying it | |
| A5 | `CompileAestheticIntent` invokes the same compiler for the bundled Quiet Archive aesthetic | |
| A6 | 🟡 Compilation updates an app-managed catalog under Application Support, keyed by stable aesthetic ID and containing the latest structured guidance | |
| A7 | 🟡 One generic `resonant/SKILL.md` instructs Codex to read the catalog on every invocation, resolve the requested aesthetic, and ask the user to choose when none is named | |
| A8 | 🟡 A project-folder picker installs the thin adapter at `.agents/skills/resonant/SKILL.md`, confirms the path, and never silently overwrites an existing skill | |

## Fit Check: R × A

| Req | Requirement | Status | A |
|---|---|---|:---:|
| R0 | Demonstrate that explicit human taste can become reusable guidance for an AI agent | Core goal | ✅ |
| R1 | 🟡 The demo must run as a native SwiftUI macOS app | Must-have | ✅ |
| R2 | A person can intentionally choose evidence and say what each reference contributes | Must-have | ✅ |
| R3 | Compilation produces structured, inspectable aesthetic guidance rather than a loose prompt | Must-have | ✅ |
| R4 | One App Intent exposes compilation outside the app | Must-have | ✅ |
| R5 | The demo remains local, deterministic, and usable without a network service | Must-have | ✅ |
| R6 | The central workflow is polished enough to explain and demonstrate within five hours | Must-have | ✅ |
| R7 | 🟡 A repo-local Resonant skill lets the user name an aesthetic and fetches its latest guidance from the app on every invocation | Must-have | ✅ |
| R8 | 🟡 Revision history, machine observations, search, CLI output, and plugin distribution are part of the later product | Out | ✅ |

## Detail A: Affordances

### UI affordances

| ID | Place | Affordance | Wires out |
|---|---|---|---|
| U1 | Library | Aesthetic title, intent, and evidence count | U2, U3, U6 |
| U2 | Library | Reference card with annotation and role picker | N1 |
| U3 | Library | Compile button | N2 |
| U4 | Compiled result | Principles, tokens, avoidances, and evidence | U5 |
| U5 | Compiled result | Copy guidance button | N3 |
| U6 | 🟡 Library | Install Resonant skill in a project button | N5 |
| U7 | 🟡 Installation result | Exact skill path and `$resonant use Quiet Archive` demo prompt | N8 |
| U8 | 🟡 Codex project task | `$resonant` invocation names and applies the latest version of an aesthetic | — |

### Non-UI affordances

| ID | Affordance | Wires out |
|---|---|---|
| N1 | In-memory selection state over bundled references | N2 |
| N2 | Deterministic `AestheticCompiler` | U4, N4 |
| N3 | System pasteboard | — |
| N4 | `CompileAestheticIntent` and App Shortcut phrase | N2 |
| N5 | 🟡 Native project-folder picker | N7 |
| N6 | 🟡 App-managed local aesthetic catalog updated by compilation | N9 |
| N7 | 🟡 Safe writer for the generic `.agents/skills/resonant/SKILL.md` adapter | U7, N8 |
| N8 | 🟡 Codex repo-local skill discovery | N9 |
| N9 | 🟡 Per-invocation catalog read and aesthetic resolution | U8 |

```mermaid
flowchart LR
  subgraph Library
    U1["U1 Aesthetic summary"] --> U2["U2 Evidence cards"]
    U2 --> N1["N1 Selection state"]
    U3["U3 Compile"] --> N2["N2 AestheticCompiler"]
    N1 --> N2
    N2 --> N6["N6 App-managed aesthetic catalog"]
    U6["U6 Install Resonant skill"] --> N5["N5 Project folder picker"] --> N7["N7 Write generic skill adapter"] --> U7["U7 Installed path and prompt"]
  end
  subgraph Result
    N2 --> U4["U4 Compiled guidance"] --> U5["U5 Copy"] --> N3["N3 Pasteboard"]
  end
  subgraph Shortcuts
    N4["N4 App Intent"] --> N2
  end
  subgraph Codex
    N7 --> N8["N8 Repo-local discovery"] --> N9["N9 Read catalog on every invocation"]
    N6 --> N9 --> U8["U8 Apply named current aesthetic"]
  end
```

## Unsolved after the demo

- Production filesystem schemas and mutation rules beyond the demo catalog.
- Real import/observation pipeline and revision invalidation.
- QMD/SQLite search split, CLI integration, and skill distribution as a plugin.
- How App Intents select among durable user-created aesthetics.
