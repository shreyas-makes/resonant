---
title: V2 Test-First Hardening - Plan
type: feat
date: 2026-07-18
artifact_contract: ce-unified-plan/v1
artifact_readiness: implementation-ready
product_contract_source: ce-plan-bootstrap
execution: code
---

# V2 Test-First Hardening - Plan

## Goal Capsule

- **Objective:** Make the existing V2 collected-image workflow demonstrably reliable: a designer imports an image, authors its judgement and role, and sees those choices change traceable compiled guidance.
- **Authority:** `docs/V2-plan.md` and the V2 acceptance contract in `docs/resonant-slices.md` define behavior; `AGENTS.md`, `PRODUCT.md`, and `DESIGN.md` constrain the Mac experience; this plan defines implementation and verification.
- **Baseline:** Implement from merge `4b59c5a` or a descendant, where the V1 commit already contains the V2 scaffold.
- **Execution profile:** Use one-test-at-a-time red -> green for missing import and UI behavior. Record existing compiler behavior with characterization tests before changing it; do not remove working code merely to manufacture a red state.
- **Stop conditions:** Stop if the work requires persistence, OCR, automatic image analysis, App Intent/copy changes, or a test-only replacement for the native file picker.
- **Tail ownership:** Finish with a verified working tree. This plan does not authorize a commit, push, or pull request.

---

## Product Contract

### Summary

V2 proves that authored human judgement changes the output. The merged V1 baseline already contains the file picker, editable reference cards, and compiler wiring, so this slice hardens that path instead of rebuilding it.

### Problem Frame

The visible V2 workflow exists, but its import boundary is private, its compiler has one narrow test, and the project has no macOS UI-test target. A demo can appear to work while regressions in image decoding, role changes, exclusion, or SwiftUI wiring go undetected.

### Requirements

**Collected reference**

- R1. Selecting a valid image in the native multi-image Mac file picker adds a reference card with a decoded thumbnail.
- R2. An imported reference derives its title from the filename stem and starts included with the existing source, prompt annotation, and Typography contribution defaults.
- R3. Cancellation, unreadable files, and corrupt image bytes add no reference and do not introduce V2 error UI.
- R4. The designer can edit the imported reference's annotation, keep at least one contribution role selected, and include or exclude it.

**Changed compilation**

- R5. Compilation reflects the current annotation and contribution roles in role-specific principles and tokens while keeping the reference attached as evidence.
- R6. Excluding the imported reference removes it and any guidance supported only by it from the next compiled result.
- R7. The seeded Quiet Archive V1 flow continues to produce principles, tokens, avoidances, and three evidence items.

**Operating boundary**

- R8. V2 stays local, deterministic, Mac-first, and in memory, with no new dependency.
- R9. The V2 controls remain keyboard-operable and expose meaningful VoiceOver labels and selected or disabled states.

### Acceptance Examples

- AE1. Given a valid image selected in the Mac file picker, when import completes, then its titled card and thumbnail appear with the established defaults.
- AE2. Given an isolated imported reference moved from Typography to Colour with an edited annotation, when it is compiled, then Typography-only output disappears, Colour guidance and tokens appear, and the edited annotation is traceable in the Colour principle.
- AE3. Given an included imported reference visible in compiled evidence, when the designer excludes it and recompiles, then the reference and its unsupported role output are absent.
- AE4. Given the untouched seeded collection, when it is compiled, then the V1 result still contains principles, tokens, avoidances, and all three seeded references.

### Scope Boundaries

**In scope**

- A concrete import seam over the existing in-memory `Reference` model.
- Compiler characterization and regression coverage through `AestheticCompiler.compile`.
- One native macOS XCUITest journey through import, judgement, role, compile, and exclusion.

**Deferred to Follow-Up Work**

- User-facing errors for unreadable or invalid images.
- Persistence, drag and drop, OCR, machine observation, and automatic image analysis.
- App Intent, copy guidance, CLI, search, or production agent integration.
- Broad view-model, protocol, importer-service, or model-layer refactors.

---

## Planning Contract

### Key Technical Decisions

- KTD1. Preserve the merged V2 scaffold and harden it through the import/compiler domain seams plus one macOS UI smoke seam. (session-settled: user-directed — chosen over domain-only coverage or backing out and rebuilding V2: it proves the real journey without discarding working code.)
- KTD2. Add one concrete URL-to-`Reference` factory on the existing model. It owns security-scoped reading, image decoding validation, filename-derived metadata, and current defaults; `ContentView` retains list mutation and silently skips failed imports.
- KTD3. Treat current compiler behavior as characterization, not new implementation. Tests use isolated references and literal role outputs so they prove annotation, role, and exclusion deltas without coupling to private helpers.
- KTD4. Drive the actual native file picker in one XCUITest with a test-owned image fixture. Do not add a launch-argument import backdoor; inability to automate the native panel reliably is a blocker to surface, not permission to change the agreed seam.
- KTD5. Keep one-or-more role enforcement in the SwiftUI control, where the last selected role is already disabled. The compiler remains tolerant of an empty role set because callers outside that control may exist later.

### High-Level Technical Design

```mermaid
flowchart TB
  Picker["Native Mac file picker"] --> Import["Reference import seam"]
  Import --> State["In-memory reference state"]
  State --> Editor["Annotation, role, and inclusion controls"]
  Editor --> Compiler["AestheticCompiler.compile"]
  Compiler --> Result["Traceable compiled result"]
  ImportTest["Import XCTest"] -. validates .-> Import
  CompilerTest["Compiler XCTest"] -. characterizes .-> Compiler
  UISmoke["macOS XCUITest"] -. proves journey .-> Picker
  UISmoke -. observes .-> Result
```

### Sequencing

U4 proves the load-bearing native picker automation before domain work begins. After that gate passes, U1 establishes the import contract, U2 locks the existing deterministic compiler behavior, and U3 completes the UI journey against those stable seams.

### Risks and Dependencies

- The local `main` checkout is behind the merged V1 baseline and contains unrelated user files. Implementation must first operate on `4b59c5a` or a descendant without overwriting those files.
- Native Open-panel automation is the principal flake risk. Use one owned fixture, stable accessibility identifiers, and no timing sleeps; stop for a seam decision if the panel is not reliably addressable on the macOS 13 target.
- Existing picker filtering does not prove bytes decode as an image. The import seam must reject corrupt image data before a card reaches the UI.

---

## Implementation Units

### U4. Preflight native picker automation

- **Goal:** Prove the agreed native Open-panel seam is automatable on the macOS 13 destination before investing in the rest of V2 hardening.
- **Requirements:** R1, R8; AE1; KTD1, KTD4.
- **Dependencies:** None.
- **Files:** `Resonant.xcodeproj/project.pbxproj`, `Resonant.xcodeproj/xcshareddata/xcschemes/Resonant.xcscheme`, `Resonant/ContentView.swift`, `ResonantUITests/V2FlowTests.swift`, `ResonantUITests/Fixtures/v2-reference.png`.
- **Approach:** Add the minimal macOS UI-test target and shared-scheme entry, then drive the native file picker with a test-owned image fixture. Add only the add-action and imported-card identifiers needed for this preflight.
- **Execution note:** Make the picker-only smoke fail at its earliest missing observable, then add only enough target configuration and accessibility surface to select the fixture and observe its card.
- **Patterns to follow:** Native SwiftUI and AppKit controls required by `AGENTS.md`; the existing `compile-aesthetic` accessibility identifier; the file-system-synchronized test target pattern in `Resonant.xcodeproj/project.pbxproj`.
- **Test scenarios:**
  - The UI-test bundle launches Resonant on macOS and opens the native image file picker.
  - Covers AE1. Selecting the bundled valid image closes the panel and adds its titled card with a visible thumbnail.
- **Verification:** The picker-only smoke runs repeatedly without sleeps or a test-only import shortcut. If the native panel is not reliably addressable, stop and surface the seam conflict before U1 or U2 begins.

### U1. Test-drive the reference import contract

- **Goal:** Replace the private URL-loading block with the smallest domain API that can reject invalid images and produce the existing imported-reference defaults.
- **Requirements:** R1, R2, R3, R8; AE1; KTD2.
- **Dependencies:** U4.
- **Files:** `Resonant/Models.swift`, `Resonant/ContentView.swift`, `ResonantTests/ReferenceImportTests.swift`.
- **Approach:** Add a concrete import factory to `Reference` rather than an importer protocol or service. Reuse it from the existing multi-selection loop; keep append order, ID assignment, and failed-import no-op behavior in the view.
- **Execution note:** Start with one failing import test, add only enough production behavior to pass it, then add the next case.
- **Patterns to follow:** The value-type `Reference` model in `Resonant/Models.swift`; XCTest with `@testable import Resonant` in `ResonantTests/AestheticCompilerTests.swift`; native security-scoped URL access in `ContentView.add(_:)`.
- **Test scenarios:**
  - Covers AE1. A valid temporary image URL plus a caller-supplied ID produces a reference whose title is the file stem, source is `File`, bytes decode, annotation matches the existing prompt, sole role is Typography, and inclusion is true.
  - A URL containing corrupt bytes produces no reference, preventing the palette fallback from disguising a failed image import.
  - An unreadable or missing URL produces no reference.
- **Verification:** The import tests fail before the factory exists, then pass after `ContentView` uses the same factory; importing multiple valid selections still preserves their order and unique IDs in the app.

### U2. Lock compiler role and evidence behavior

- **Goal:** Preserve the already-working compiler semantics that make authored judgement visible and keep V1 intact.
- **Requirements:** R5, R6, R7, R8; AE2, AE3, AE4; KTD3, KTD5.
- **Dependencies:** U4.
- **Files:** `Resonant/AestheticCompiler.swift`, `ResonantTests/AestheticCompilerTests.swift`.
- **Approach:** Extend the existing public-API tests with isolated reference fixtures and literal expected role outputs. Change production code only when a characterization exposes a mismatch with the Product Contract.
- **Execution note:** Because this behavior predates the plan, first record its green characterization honestly. Any discovered contract mismatch becomes its own failing test followed by the minimum fix; do not delete behavior to force red.
- **Patterns to follow:** The existing `AestheticCompiler.compile` entry point and current XCTest test style.
- **Test scenarios:**
  - Covers AE2. Compiling a sole Typography reference emits the Typography principle and `type.scale`; after changing the same reference to Colour and editing its annotation, Typography output disappears while the Colour principle, `color.paper`, `color.signal`, and edited annotation appear.
  - Covers AE3. Excluding the sole reference removes it from evidence and removes every role-specific principle and token that only it supported.
  - A reference with multiple roles contributes to every selected role without duplicating evidence.
  - Covers AE4. Compiling `Reference.quietArchive` returns at least one principle, token, and avoidance plus exactly the three seeded evidence items.
- **Verification:** Tests observe only `AestheticCompiler.compile` output, remain deterministic, and pass without mocks or private-helper assertions.

### U3. Prove the V2 Mac journey with one UI smoke

- **Goal:** Exercise the actual V2 workflow through the native macOS interface and protect the SwiftUI bindings that domain tests cannot see.
- **Requirements:** R1, R4, R5, R6, R7, R8, R9; AE1, AE2, AE3; KTD1, KTD4.
- **Dependencies:** U1, U2, U4.
- **Files:** `Resonant/ContentView.swift`, `ResonantUITests/V2FlowTests.swift`.
- **Approach:** Extend the preflight into one complete journey and add only the accessibility identifiers required to address the imported card and thumbnail, annotation, role and inclusion controls, compile action, and result content.
- **Execution note:** First make the UI test fail at the earliest missing observable, then add only the target configuration or identifier needed to advance to the next observable.
- **Patterns to follow:** Native SwiftUI and AppKit controls required by `AGENTS.md`; existing `compile-aesthetic` accessibility identifier; accessibility and interaction rules in `DESIGN.md`.
- **Test scenarios:**
  - The app launches with the three seeded Quiet Archive cards before any V2 action.
  - Covers AE1. Choosing the fixture through the native file picker adds its titled card and visible thumbnail.
  - Before assigning Colour to the import, excluding the seeded Field Notes reference makes the import the sole Colour source while leaving Typography and Spacing evidence included.
  - Covers AE2. Replacing the prompt annotation, selecting Colour before deselecting Typography, and compiling shows the imported title, Colour evidence label, edited annotation in the Colour principle, and a Colour token.
  - Covers AE3. Returning to the composer, excluding the imported reference, and recompiling removes its title and all Colour output while the remaining seeded Typography and Spacing references still compile.
  - Keyboard navigation reaches every changed control, and VoiceOver exposes meaningful labels plus selected and disabled states.
- **Verification:** The UI test runs as part of the shared Mac scheme without sleeps, test-only import shortcuts, network access, or persistence; manual checks confirm keyboard operation, VoiceOver labels/states, a resized window, larger text, Reduce Motion, and Increase Contrast; the same journey remains demoable in under 60 seconds.

---

## Verification Contract

| Gate | Command or check | Proves |
|---|---|---|
| Domain tests | `xcodebuild -project Resonant.xcodeproj -scheme Resonant -destination 'platform=macOS' -only-testing:ResonantTests test` | Import validation, compiler deltas, exclusion, and V1 regression |
| UI smoke | `xcodebuild -project Resonant.xcodeproj -scheme Resonant -destination 'platform=macOS' -only-testing:ResonantUITests/V2FlowTests test` | Native picker through changed and excluded compilation |
| Full suite | `xcodebuild -project Resonant.xcodeproj -scheme Resonant -destination 'platform=macOS' test` | Shared scheme includes both test targets and all checks pass together |
| Manual acceptance | Perform the V1 script, then the V2 script from `docs/resonant-slices.md`, including accessibility settings | Visual quality, native panel behavior, keyboard/pointer interaction, VoiceOver labels/states, resized-window and larger-text layout, Reduce Motion, Increase Contrast, and sub-60-second demo timing |

Each red-green cycle records the expected failing assertion before production changes and returns the focused test to green before moving on. Existing compiler characterization is the explicit exception because the behavior merged before its tests.

---

## Definition of Done

- U1's import tests prove valid, corrupt, and unreadable inputs through the production import seam.
- U2's compiler tests prove annotation, role, exclusion, multi-role, and seeded V1 behavior through `AestheticCompiler.compile`.
- U4's picker preflight proves the native Open panel can select the owned fixture before domain implementation begins.
- U3's single macOS UI smoke proves the native V2 journey, including recompilation after exclusion.
- The full shared-scheme test run passes on a macOS destination.
- The V1 and V2 manual demo scripts pass within their stated timing budgets.
- No persistence, OCR, analysis, App Intent/copy work, new dependency, test-only import backdoor, or unrelated refactor is present.
- Failed approaches, unused identifiers, duplicate fixtures, and other abandoned code are removed from the final diff.

---

## Sources and Research

- `docs/V2-plan.md` defines the V2 outcome and explicit non-goals.
- `docs/resonant-slices.md` defines the V1/V2 scripts, acceptance checks, and affordance wiring.
- `Resonant/ContentView.swift`, `Resonant/Models.swift`, and `Resonant/AestheticCompiler.swift` on merge `4b59c5a` establish that V2 behavior already exists and identify the three test seams.
- `Resonant.xcodeproj/project.pbxproj` shows a hosted unit-test target but no UI-test target; `ResonantTests/AestheticCompilerTests.swift` provides the XCTest pattern to extend.
