---
shaping: true
---

# Resonant — Demo slices

Each slice is vertical: it starts from a user action, crosses the minimum state/mechanism it needs, and ends in visible UI. V2 and V3 add capability without invalidating the earlier demos.

## Slice order

| Slice | What it proves | Demoable outcome | Budget | Shape parts |
|---|---|---|---:|---|
| V1 | Evidence can become guidance | Launch with the seeded Quiet Archive references, compile them, and inspect a structured result | 60 min | A1, A3, A4 |
| V2 | Human judgement changes the output | Add a reference image, annotate it, assign its contributions, and see it appear in a new compilation | 90 min | A1, A2, A3, A4 |
| V3 | Compiled taste can leave the app | Copy compiled guidance for an agent and invoke compilation through an App Shortcut result dialog | 45 min | A3, A4, A5 |

After V3: spend 45 minutes on rehearsal and demo-blocking fixes, leaving 30 minutes contingency. These are launch-readiness tasks, not additional product slices.

## V1 — Seeded evidence → compiled guidance

### Demo script

1. Launch Resonant and introduce the single named aesthetic, Quiet Archive.
2. Point to three seeded references, their annotations, and contribution roles.
3. Tap **Compile aesthetic**.
4. Show principles, tokens, avoidances, and the evidence list on the result screen.

### Acceptance

- Cold launch visibly shows Quiet Archive and three reference cards without setup or network.
- Compile opens a result screen containing at least one principle, token, avoidance, and evidence item.
- The presenter can complete the slice demo in under 45 seconds.

### V1 affordances

| ID | Place | Affordance | Wires out |
|---|---|---|---|
| V1-U1 | Composer | Quiet Archive title, intent, and seeded reference cards | V1-U2 |
| V1-U2 | Composer | Compile button | V1-N2 |
| V1-U3 | Result | Principles, tokens, avoidances, and evidence | — |
| V1-N1 | State | Seeded reference data | V1-U1, V1-N2 |
| V1-N2 | Compiler | Deterministic aesthetic compiler | V1-U3 |

### V1 Wiring Diagram

```mermaid
flowchart LR
  subgraph Composer
    V1N1["V1-N1 Seeded evidence"] --> V1U1["V1-U1 Quiet Archive cards"]
    V1U1 --> V1U2["V1-U2 Compile"]
  end
  subgraph Compiler
    V1U2 --> V1N2["V1-N2 Deterministic compiler"]
    V1N1 --> V1N2
  end
  subgraph Result
    V1N2 --> V1U3["V1-U3 Structured guidance"]
  end
```

## V2 — Collected image + judgement → changed compilation

### Demo script

1. Tap **Add reference images** and choose one image from the Mac file picker.
2. Replace the placeholder annotation with the specific quality worth reusing.
3. Choose one or more of Typography, Colour, or Spacing as its contributions.
4. Compile and show that the collected image appears in Evidence and its role affects the generated principles/tokens.

### Acceptance

- A selected photo visibly appears as a new reference card.
- The annotation and contribution roles are editable in the composer.
- Excluding a reference removes it from the next result's evidence list.
- Changing the collected reference's role changes the next result's role-specific guidance.
- The presenter can complete the slice demo in under 60 seconds.

### V2 affordances

| ID | Place | Affordance | Wires out |
|---|---|---|---|
| V2-U1 | Composer | Add-reference Mac file picker | V2-N1 |
| V2-U2 | Composer | Image card with annotation field, include toggle, and contribution toggles | V2-N2 |
| V2-U3 | Composer | Compile button | V2-N3 |
| V2-U4 | Result | Updated structured guidance and traceable evidence | — |
| V2-N1 | Files | Image data loader | V2-N2 |
| V2-N2 | State | In-memory image, annotation, roles, and selection | V2-U2, V2-N3 |
| V2-N3 | Compiler | Shared deterministic compiler | V2-U4 |

### V2 Wiring Diagram

```mermaid
flowchart LR
  subgraph Files
    V2U1["V2-U1 Add image"] --> V2N1["V2-N1 Load image data"]
  end
  subgraph Composer
    V2N1 --> V2N2["V2-N2 Reference state"] --> V2U2["V2-U2 Annotate and assign role"]
    V2U2 --> V2N2
    V2U3["V2-U3 Compile"] --> V2N3["V2-N3 Compiler"]
    V2N2 --> V2N3
  end
  subgraph Result
    V2N3 --> V2U4["V2-U4 Changed guidance and evidence"]
  end
```

## V3 — Compiled guidance → agent-facing handoff

### Demo script

1. On the compiled result, tap **Copy for an agent** and show the success state.
2. Open Shortcuts or invoke Siri with “Compile Quiet Archive in Resonant.”
3. Show the App Intent dialog reporting the locally compiled principles, tokens, and evidence count.

### Acceptance

- Copy writes readable Markdown containing principles, tokens, avoidances, and evidence to the pasteboard.
- The Resonant App Shortcut is discoverable by its phrase.
- Running it visibly returns a successful compilation summary without opening the app or using a network.
- The presenter can complete the slice demo in under 30 seconds.

### V3 affordances

| ID | Place | Affordance | Wires out |
|---|---|---|---|
| V3-U1 | Result | Copy for an agent button and copied state | V3-N1 |
| V3-U2 | Shortcuts/Siri | Compile Quiet Archive phrase | V3-N2 |
| V3-U3 | Shortcuts/Siri | Intent result dialog | — |
| V3-N1 | System | Pasteboard containing compiled Markdown | — |
| V3-N2 | App Intent | `CompileAestheticIntent` | V3-N3 |
| V3-N3 | Compiler | Shared deterministic compiler | V3-U3 |

### V3 Wiring Diagram

```mermaid
flowchart LR
  subgraph Result
    V3U1["V3-U1 Copy for an agent"] --> V3N1["V3-N1 Markdown pasteboard"]
  end
  subgraph Shortcuts
    V3U2["V3-U2 Shortcut phrase"] --> V3N2["V3-N2 App Intent"]
    V3N2 --> V3N3["V3-N3 Shared compiler"] --> V3U3["V3-U3 Result dialog"]
  end
```

## Launch readiness after V3

- Run the complete evidence → judgement → compile → handoff story twice without developer intervention.
- Fix only issues that block or confuse that story.
- Capture one composer screenshot and one compiled-result screenshot as fallback.
- Stop adding scope.

## Next steps after the demo

1. Validate the compiled schema against 3–5 real creative-agent tasks.
2. Define canonical `Reference`, `Aesthetic`, and compiled-output YAML fixtures on disk.
3. Persist image references and annotations locally; keep machine observations mocked until the human loop works.
4. Add revision hashes and deterministic rebuilds, then SQLite indexing.
5. Add QMD/search and CLI/skill integration only after a real reference library makes retrieval necessary.
