---
shaping: true
---

# Resonant — Demo slices

## Slice order

| Slice | Demoable outcome | Budget | Shape parts |
|---|---|---:|---|
| V1 | 🟡 Launch the Mac app and browse the Quiet Archive evidence set | 45 min | A1, A2 |
| V2 | Change contribution roles, compile, and inspect traceable guidance | 105 min | A2, A3, A4 |
| V3 | Run “Compile Quiet Archive in Resonant” through Shortcuts/Siri | 45 min | A5 |
| V4 | 🟡 Install the Resonant project skill and use it to fetch a named aesthetic from the app on invocation | 45 min | A6, A7, A8 |

The remaining 30 minutes are contingency. Stop adding product scope after V4.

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

## V4 affordances

| ID | Affordance | Wires out |
|---|---|---|
| V4-N1 | 🟡 Compilation updates the app-managed local aesthetic catalog | V4-N5 |
| V4-U1 | 🟡 Install Resonant skill in a project button | V4-N2 |
| V4-N2 | 🟡 Native project-folder picker | V4-N3 |
| V4-N3 | 🟡 Write the generic `.agents/skills/resonant/SKILL.md` adapter without silently overwriting | V4-U2, V4-N4 |
| V4-U2 | 🟡 Installation success with exact path and `$resonant use <aesthetic>` prompt | V4-U3 |
| V4-N4 | 🟡 Codex repo-local skill discovery | V4-N5 |
| V4-N5 | 🟡 Read the current catalog and resolve the requested aesthetic on every invocation | V4-U3 |
| V4-U3 | 🟡 Fresh Codex task applies the latest named aesthetic to project work | — |

```mermaid
flowchart LR
  V4N1["V4-N1 Compile to app catalog"] --> V4N5["V4-N5 Fetch named aesthetic on invocation"]
  V4U1["V4-U1 Install Resonant skill"] --> V4N2["V4-N2 Choose project"] --> V4N3["V4-N3 Write generic adapter"]
  V4N3 --> V4U2["V4-U2 Show path and prompt"]
  V4N3 --> V4N4["V4-N4 Codex discovers skill"] --> V4N5 --> V4U3["V4-U3 Apply latest aesthetic"]
  V4U2 --> V4U3
```

## Demo readiness checklist

- Cold launch reaches the library without setup or network.
- The presenter can explain evidence → judgement → compiled guidance in under 90 seconds.
- Changing one contribution visibly changes the compiled output.
- App Intent returns a successful compilation summary.
- Installing creates one valid repo-local `resonant` skill containing no copied aesthetic guidance.
- A fresh Codex task can invoke `$resonant use Quiet Archive`, fetch that aesthetic from the app-managed catalog, and apply it to project work.
- Editing and recompiling Quiet Archive in Resonant changes the result of the next invocation without reinstalling the skill.
- If no aesthetic is named, the skill reads the current catalog and asks the user to choose; an unknown name produces a clear error.
- An existing project skill is never overwritten without explicit confirmation.
- Screenshots of the library, compiled result, installation success, and Codex result exist as fallbacks.

## Next steps after the demo

1. Validate the compiler schema with 3–5 real creative-agent tasks before expanding persistence beyond the demo catalog.
2. Stabilize the demo catalog into canonical `Reference`, `Aesthetic`, and compiled-output fixtures on disk.
3. Add file import and human annotation; keep machine observations mocked until the human loop works.
4. Add revision hashes and deterministic rebuilds, then SQLite indexing.
5. Add QMD/search, CLI integration, and plugin distribution only after a real reference library makes retrieval necessary.
