---
title: "feat: Demo Resonant through one live landing-page transformation"
date: 2026-07-18
type: feat
artifact_contract: ce-unified-plan/v1
artifact_readiness: implementation-ready
product_contract_source: ce-plan-bootstrap
execution: code
---

# Demo Resonant through one live landing-page transformation

## Goal Capsule

- **Objective:** Prove that a curated image-and-note collection can become reusable aesthetic guidance that a fresh Codex task applies to a real landing-page hero.
- **Authority:** This plan supersedes sequential V2, V3, and V4 execution for the hackathon window; `docs/resonant-frame.md` and `docs/resonant-shaping.md` remain the product narrative.
- **Execution profile:** Extend the existing iPad-capable V2 worktree, reuse the current deterministic compiler, and stop after two consecutive successful rehearsals.
- **Stop condition:** A fresh task reads the latest saved Quiet Archive guidance through the repo-local skill and produces a working, focused hero-only redesign.

---

## Product Contract

### Summary

Build the complete hackathon proof as one vertical slice: plain hero, Resonant compilation, durable named guidance, repo-local skill invocation, and a visible before/after redesign.

### Problem Frame

Completing and testing V2, V3, and V4 separately no longer fits the available time. Most V2 product behavior already exists; the missing load-bearing bridge is between compiled guidance and a fresh Codex task working in a real project. App Intents, installer UI, and broader automation do not strengthen that central claim.

### Requirements

- R1. The demo begins with a working but deliberately plain, semantic landing-page hero whose transformation is visually obvious.
- R2. Resonant shows the prepared Quiet Archive evidence and human notes, then compiles them through the existing deterministic compiler.
- R3. Compilation saves the latest Quiet Archive Markdown to one stable catalog entry inside the iPad Simulator app container.
- R4. A preinstalled repo-local Resonant skill contains no copied aesthetic guidance and reads the current catalog entry on every invocation.
- R5. A fresh Codex task can invoke the skill by the visible name `Quiet Archive` and modify only the landing-page hero.
- R6. The resulting hero visibly reflects the compiled typography, colour, spacing, evidence, and avoidances while preserving semantic structure and accessibility.
- R7. Missing catalog data or an unavailable simulator produces a clear failure instead of invented or stale guidance.
- R8. The entire live sequence is rehearsable in minutes and has a recorded or captured fallback.

### Acceptance Examples

- AE1. Given the plain hero and a booted demo iPad, when Quiet Archive is compiled and the skill is invoked from a fresh task, then only the hero changes and the refreshed page visibly matches the saved guidance.
- AE2. Given no readable Quiet Archive catalog entry, when the skill is invoked, then it stops with a clear recovery instruction and makes no project edits.
- AE3. Given a successful rehearsal, when the live agent is delayed or fails, then the presenter can show the captured successful before/after and focused diff.

### Scope Boundaries

#### Included now

- One aesthetic: Quiet Archive.
- One durable Markdown catalog entry.
- One preinstalled repo-local skill.
- One self-contained landing-page hero.
- One fresh-task transformation and fallback capture.

#### Deferred to Follow-Up Work

- Sequential V2 hardening and comprehensive regression coverage.
- V3 App Intent, Shortcuts, and Siri behavior.
- V4 project picker, installer UI, overwrite confirmation, and multi-aesthetic chooser.
- Native document-picker automation and imported-reference persistence.
- Catalog versioning, revision history, SQLite, QMD/search, CLI, MCP, plugin distribution, OCR, and network services.
- Deployment and full-site redesign.

---

## Planning Contract

### Key Technical Decisions

- KTD1. Ship one all-at-once vertical demo slice. (session-settled: user-directed — chosen over completing V2, V3, and V4 sequentially: the remaining time must prove the complete product claim.)
- KTD2. Reuse `CompiledAesthetic.markdown` as the sole catalog contract; do not add JSON, Codable models, schema versioning, or a database.
- KTD3. Resolve the booted iPad Simulator's Resonant data container from the host, then map visible name `Quiet Archive` to `Library/Application Support/Resonant/aesthetics/quiet-archive.md` inside that sandbox. The host's normal Application Support directory is not the iOS app's storage.
- KTD4. Check the thin skill into the prepared landing-page project before opening the demo task. The live story is skill invocation, not skill installation.
- KTD5. Keep the landing page dependency-free and self-contained so Codex produces one focused diff and the browser refresh is deterministic.
- KTD6. Use one atomic catalog write and one runnable writer check; use a bounded rehearsal for the cross-product agent workflow.

### High-Level Technical Design

```mermaid
flowchart TB
  A["Prepared images and human notes"] --> B["Existing AestheticCompiler"]
  B --> C["Quiet Archive Markdown in iPad app container"]
  C --> D["Repo-local Resonant skill in fresh Codex task"]
  D --> E["Plain landing-page hero"]
  E --> F["Focused redesigned hero and before/after reveal"]
```

### Sequencing

Publish current guidance first, prepare the one-file project and skill second, then freeze the build and rehearse the exact presentation twice. Polishing unrelated app surfaces is outside the plan.

### Risks and Dependencies

- The implementation baseline is the iOS-capable `codex/v2-tdd-hardening` worktree; reconciling it with divergent root `main` is not part of the demo window.
- Only one iPad Simulator should be booted so the skill resolves the intended app container.
- Any test or launch that clears simulator state must happen before the final compilation, not after it.
- Live agent latency is mitigated by one file, an exact invocation, a clean starting state, and a recorded successful fallback.
- The golden path proceeds to Codex only after Resonant visibly confirms that the current Quiet Archive guidance was saved; a save failure stays in the app for retry.

---

## Implementation Units

**Target worktree:** Resolve every implementation-unit path and verification action inside `.worktrees/codex/v2-tdd-hardening`; leave root `main` untouched during this plan.

### U1. Publish the latest named aesthetic

- **Goal:** Make the existing Compile action persist the current Quiet Archive guidance as one host-readable catalog entry in the iPad Simulator sandbox.
- **Requirements:** R2, R3, R7; KTD2, KTD3, KTD6.
- **Dependencies:** None.
- **Files:** `Resonant/AestheticCatalog.swift`, `Resonant/ContentView.swift`, `ResonantTests/AestheticCatalogTests.swift`.
- **Approach:** Add one Foundation-backed writer around the existing Markdown output. Write `quiet-archive.md` under `Library/Application Support/Resonant/aesthetics` relative to the app container, create the directory when needed, and replace the entry atomically. Transition to the result only after the save succeeds and show a compact `Quiet Archive ready for the Resonant skill` status. On failure, remain on the evidence screen, state that Quiet Archive was not saved, and let Compile retry.
- **Execution note:** Implement the writer from one failing round-trip test, then wire it into the existing Compile action.
- **Patterns to follow:** `AestheticCompiler.compile`, `CompiledAesthetic.markdown`, and the focused XCTest style already used by compiler/import tests.
- **Test scenarios:**
  - Compiling Quiet Archive and publishing it creates the stable named entry with the exact current Markdown.
  - Publishing the same name after changed guidance replaces the old contents rather than creating a second entry.
  - An unwritable catalog location reports failure and does not claim a successful save.
- **Verification:** The focused writer tests pass and a simulator compilation leaves a readable, current Quiet Archive file in the app container.

### U2. Prepare the landing-page project and thin skill

- **Goal:** Give a fresh Codex task the smallest honest surface for reading current Resonant guidance and transforming only a hero fold.
- **Requirements:** R1, R4, R5, R6, R7; KTD3, KTD4, KTD5.
- **Dependencies:** U1.
- **Files:** `demo/landing-page/index.html`, `demo/landing-page/.agents/skills/resonant/SKILL.md`, `demo/landing-page/tests/resonant-skill-smoke.sh`.
- **Approach:** Create one semantic hero with stable copy and intentionally plain styling. The generic skill resolves the booted Resonant simulator container, maps `Quiet Archive` to `Library/Application Support/Resonant/aesthetics/quiet-archive.md`, reads it fresh, inspects the existing page, and applies only supported guidance to the hero. It must stop before editing when the simulator, catalog, or requested aesthetic is unavailable.
- **Execution note:** Keep the skill primitive and inspectable; the prompt owns aesthetic judgment, while the smoke check protects discovery and catalog resolution.
- **Patterns to follow:** Repo-local skill discovery under `.agents/skills`, skill metadata conventions, and the existing Quiet Archive vocabulary.
- **Test scenarios:**
  - The smoke check finds a valid skill and resolves the current Quiet Archive entry from the only booted demo simulator.
  - The skill contains no copied principles, tokens, avoidances, or evidence notes.
  - A missing entry exits before changing `index.html` and tells the presenter to compile Quiet Archive.
  - A fresh task changes only the hero in `index.html`, preserves its content and semantics, and visibly applies saved typography, colour, spacing, and avoidances.
  - The redesigned hero retains its landmark and heading order, accessible names, keyboard operation for interactive elements, and sufficient text contrast.
- **Verification:** The static page opens without a build step; the smoke check passes; a fresh Codex task produces a focused one-file diff from the exact demo invocation.

### U3. Freeze and rehearse the presentation

- **Goal:** Turn the working vertical slice into a reliable two-minute stage sequence with a fallback.
- **Requirements:** R8; AE1, AE3.
- **Dependencies:** U1, U2.
- **Files:** `.maestro/v2-ipad.yaml`, `docs/demo-runbook.md`.
- **Approach:** Record the exact presentation order, invocation, expected visual checkpoints, simulator/browser state, recovery cues, and fallback asset locations. Rehearse from the same clean landing-page state in a fresh task, then capture one successful run and the final focused diff.
- **Patterns to follow:** The evidence → judgement → compiled guidance narrative in `docs/resonant-frame.md` and the fallback requirement in `docs/resonant-slices.md`.
- **Test expectation:** None — this unit packages and rehearses already-tested behavior.
- **Verification:** Two consecutive rehearsals complete without improvisation; the fallback recording, before image, after image, and diff are locally available.

---

## Verification Contract

| Gate | Evidence | Done signal |
|---|---|---|
| Catalog behavior | Focused Resonant XCTest run including `AestheticCatalogTests` and existing compiler tests | Current Markdown is atomically saved and failure is surfaced |
| iPad app smoke | `.maestro/v2-ipad.yaml`, without native document-picker automation or state clearing after final compile | Quiet Archive compiles and the result is visible |
| Skill preflight | Landing-page skill smoke check against the single booted demo simulator | Fresh catalog entry resolves; copied guidance is absent from the skill |
| Golden path | Fresh Codex task uses Quiet Archive on the plain hero | One focused diff; a visibly redesigned, working hero; preserved landmarks, heading order, accessible names, keyboard operation, and text contrast |
| Presentation fallback | Rehearsal capture and known-good before/after artifacts | Demo can continue without the live agent |

---

## Definition of Done

- Quiet Archive compilation writes the current Markdown entry inside the demo iPad's app container.
- The prepared landing-page project starts as one plain, working hero and contains a discoverable generic Resonant skill.
- The skill reads the named entry at invocation time and contains no copied aesthetic guidance.
- A fresh Codex task changes only the hero and the browser shows a clear before/after tied to the evidence and notes.
- Missing data fails clearly without editing the page.
- The exact presentation succeeds twice and a successful recording plus before/after artifacts exist.
- No V3, installer, generalized persistence, picker automation, dependency, deployment, or broader redesign work is added.

---

## Sources and Research

- `docs/resonant-frame.md` defines the evidence-to-agent product claim.
- `docs/resonant-shaping.md` defines the compiler, app-managed catalog, and generic skill boundaries.
- `docs/resonant-slices.md` supplies the original V4 acceptance and fallback requirements; this plan collapses the version sequence into one slice.
- `Resonant/AestheticCompiler.swift`, `Resonant/Models.swift`, and `Resonant/ContentView.swift` provide the existing compiler and Markdown seam.
- Repository research confirmed the iPad-capable V2 worktree is the appropriate execution baseline and that no catalog or skill exists yet.
