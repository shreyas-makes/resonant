---
shaping: true
---

# Resonant — Demo slices

## Slice order

| Slice | Demoable outcome | Budget | Shape parts |
|---|---|---:|---|
| V1 | Launch in Simulator and browse the Quiet Archive evidence set | 45 min | A1, A2 |
| V2 | Change contribution roles, compile, and inspect traceable guidance | 105 min | A2, A3, A4 |
| V3 | Run “Compile Quiet Archive in Resonant” through Shortcuts/Siri | 45 min | A5 |
| V4 | Rehearse the golden path, fix only demo blockers, and capture fallback screenshots | 45 min | A1–A5 |

The remaining 30 minutes are contingency. Stop adding product scope after V3.

## V1 affordances

| ID | Affordance | Wires out |
|---|---|---|
| V1-U1 | Aesthetic summary | V1-U2 |
| V1-U2 | Bundled reference cards | V1-N1 |
| V1-N1 | Bundled reference data | V1-U2 |

```mermaid
flowchart LR
  V1N1["V1-N1 Bundled data"] --> V1U2["V1-U2 Reference cards"]
  V1U1["V1-U1 Summary"] --> V1U2
```

## V2 affordances

| ID | Affordance | Wires out |
|---|---|---|
| V2-U1 | Include toggle and contribution role picker | V2-N1 |
| V2-U2 | Compile button | V2-N2 |
| V2-U3 | Structured result with evidence | V2-U4 |
| V2-U4 | Copy guidance | V2-N3 |
| V2-N1 | In-memory selection | V2-N2 |
| V2-N2 | Deterministic compiler | V2-U3 |
| V2-N3 | Pasteboard | — |

```mermaid
flowchart LR
  V2U1["V2-U1 Curate"] --> V2N1["V2-N1 Selection"] --> V2N2["V2-N2 Compiler"]
  V2U2["V2-U2 Compile"] --> V2N2 --> V2U3["V2-U3 Result"] --> V2U4["V2-U4 Copy"] --> V2N3["V2-N3 Pasteboard"]
```

## V3 affordances

| ID | Affordance | Wires out |
|---|---|---|
| V3-U1 | App Shortcut phrase | V3-N1 |
| V3-N1 | Compile App Intent | V3-N2 |
| V3-N2 | Shared deterministic compiler | V3-U2 |
| V3-U2 | Intent result dialog | — |

```mermaid
flowchart LR
  V3U1["V3-U1 Shortcut phrase"] --> V3N1["V3-N1 App Intent"] --> V3N2["V3-N2 Compiler"] --> V3U2["V3-U2 Result dialog"]
```

## V4 acceptance

- Cold launch reaches the library without setup or network.
- The presenter can explain evidence → judgement → compiled guidance in under 90 seconds.
- Changing one contribution visibly changes the compiled output.
- App Intent returns a successful compilation summary.
- A screenshot of the library and result exists if Simulator or Shortcuts misbehaves.

## Next steps after the demo

1. Validate the compiler schema with 3–5 real creative-agent tasks before designing persistence.
2. Define canonical `Reference`, `Aesthetic`, and compiled-output YAML fixtures on disk.
3. Add file import and human annotation; keep machine observations mocked until the human loop works.
4. Add revision hashes and deterministic rebuilds, then SQLite indexing.
5. Add QMD/search and CLI/skill integration only after a real reference library makes retrieval necessary.
