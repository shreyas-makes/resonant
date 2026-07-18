# Resonant design system — Afterimage

## Direction

Resonant should feel like a half-remembered image held inside a precise creative instrument.

The reference combines a pale, cool sky with a blurred field of ember orange, marigold, olive, and charcoal. Heavy grain makes the image tactile; a single sharp white mark creates confidence and focus. Carry forward that contrast:

- **Atmosphere is soft:** imagery, collection headers, and empty space may feel hazy, layered, and imperfect.
- **Judgement is sharp:** text, controls, selections, and compiled output are crisp, aligned, and unmistakable.
- **Colour has weight:** orange and yellow appear in concentrated fields or selected states, never as scattered decoration.
- **The interface stays native:** this is a Mac tool, not a poster placed inside a window.

The theme is **Afterimage**: evocative without nostalgia cosplay, expressive without making the work surface noisy.

## Design test

Every visual decision should pass both questions:

1. Does this help the user collect, interpret, or compile taste?
2. Does it preserve the soft-atmosphere / sharp-judgement contrast?

If neither is true, remove it.

## Colour

Use a restrained product palette with one committed atmospheric moment per screen. The sampled reference colours are starting points, not a mandate to reproduce the image literally.

| Role | Value | Use |
| --- | --- | --- |
| Mist | `#E2EAE7` | Main window field and quiet empty space |
| Chalk | `#F6F5EF` | Reading surfaces and editable content |
| Ink | `#282A25` | Primary text, icons, and high-emphasis actions |
| Moss | `#3F4535` | Dark atmospheric panels and secondary depth |
| Ember | `#CC6419` | Selection, focus, and meaningful status |
| Marigold | `#E39926` | Supporting image fields and warmer selected states |
| Straw | `#D9C8A2` | Subtle warm tint, separators, and image placeholders |

Rules:

- Default to **Ink on Mist or Chalk**. These combinations comfortably exceed WCAG AA.
- Use **Chalk on Ink or Moss** for dark actions and focused panels.
- Use **Ink**, not white, on Ember or Marigold for small text.
- Ember marks the current choice or completed transformation. It is not ornamental confetti.
- Keep semantic error, warning, and success colours distinct from the brand palette and use macOS system colours where possible.
- Do not use gradients as generic decoration. A blurred image may contain natural colour transitions; UI surfaces remain solid.

## Typography

Use Apple system families so the interface remains native and dependable.

- **Display:** New York / SwiftUI `.serif`, medium weight. Reserve it for the aesthetic name and the compiled document title.
- **Interface:** SF Pro / SwiftUI default. Use for buttons, annotations, body copy, menus, and form controls.
- **Metadata:** SF Mono / `.monospaced()`. Use sparingly for source names, counts, short status labels, and token values.

Scale:

| Role | Size | Style |
| --- | ---: | --- |
| Aesthetic title | 44–52 pt | Serif medium, tracking no tighter than `-1` |
| Screen title | 28–34 pt | Serif medium or system semibold |
| Section title | 17–20 pt | System semibold |
| Body / annotation | 14–16 pt | System regular |
| Metadata | 11–12 pt | Monospaced medium |

Keep prose near 65 characters per line. Do not use display typography for buttons, tags, or data. Avoid all-caps except short, functional metadata such as `LOCAL` or `3 REFERENCES`.

## Layout and rhythm

The image is split into a quiet upper field and a dense lower field. Translate that into hierarchy, not a literal 50/50 composition.

- Give each screen a generous quiet introduction, then let the working content become denser below it.
- Use an 8 pt spacing unit: `4, 8, 12, 16, 24, 32, 48`.
- Use 24–32 pt window margins. Keep the main reading column between 640 and 760 pt where practical.
- Align titles, controls, reference images, and compiled text to a stable leading edge.
- Prefer one continuous work surface with dividers over a stack of floating cards.
- A reference row may have a solid Chalk surface and a 1 px low-contrast divider. Do not combine borders with broad shadows.
- Corners stay Mac-like: 6–10 pt for controls and compact surfaces; 12 pt maximum for larger panels. Pills are only for true tags or segmented choices.
- Support window resizing. At narrow widths, contribution controls wrap below the annotation before text or thumbnails become cramped.

## Image treatment

References are the emotional material of the app. Let them carry the visual richness.

- Show reference images at a consistent crop while preserving a way to inspect the full image.
- Use `scaledToFill` for thumbnails and `scaledToFit` for inspection.
- Do not apply blur to user references by default; their source character is evidence.
- Use soft blur only for a derived atmospheric backdrop, never for the sole copy of an image.
- Grain belongs to atmospheric imagery, not text or controls. If used, apply a subtle raster texture at 3–6% opacity; do not generate a procedural noise layer in SwiftUI.
- Never place body text directly over a busy image. Use a solid Ink/Moss field or a strong localized scrim with verified contrast.
- Keep overlays crisp. The reference’s white mark works because it is sharp against the haze.

## Components

### Collection header

Use a quiet Mist field with the aesthetic title, a one-sentence purpose, and compact metadata. One cropped reference may become an edge-to-edge atmospheric strip, but it must not compete with the title.

### Add reference

Use the native file importer. Present one clear bordered or tinted action near the collection header. The label should describe the result: **Add reference images**. Drag and drop may be added only when the app actually supports it.

### Reference row

Treat each reference as evidence, not a decorative card:

- image at the leading edge;
- source and title next;
- editable judgement given the most horizontal room;
- inclusion control at the trailing edge;
- contribution roles beneath, separated by a divider.

Included references use Chalk with Ink text. Excluded references remain legible but recede through surface tint and control state, not whole-row opacity below readable contrast.

### Contribution choices

Use native button-style toggles or a compact multi-select vocabulary. Selected roles use Ember or Marigold with Ink text; unselected roles use a neutral fill. Icons support the labels but never replace them.

### Primary action

Use one Ink-filled action per screen with Chalk text. It should describe the transformation: **Compile aesthetic** or **Copy guidance**. Disabled actions keep their label readable and explain the missing requirement nearby when it is not obvious.

### Compiled guidance

This is the sharpest surface in the app: Chalk background, stable measure, strong typographic hierarchy, clean dividers, and monospaced token values. Evidence remains visible beside or below every conclusion. Avoid decorative atmosphere inside long-form guidance.

## Interaction and motion

- Prefer standard macOS focus rings, keyboard navigation, menus, file panels, and pointer behaviours.
- Give every control a clear default, hover, pressed, focused, disabled, and selected state.
- Use 150–220 ms ease-out transitions for inclusion, selection, and copy confirmation.
- Motion communicates state only. No page-load choreography, parallax, bounce, or looping grain.
- Respect Reduce Motion, Increase Contrast, and Reduce Transparency.
- Never encode inclusion or contribution using colour alone; retain labels, checkmarks, or control state.
- Keep minimum hit targets at 28 pt and prefer 32–36 pt for primary toolbar actions.

## Voice

Write like a calm studio assistant: direct, observant, and specific.

- Prefer **What should Resonant learn from this image?** over abstract prompts.
- Prefer **3 references included** over **3 evidence** when clarity matters.
- Name the user’s action and its result: **Compile aesthetic**, **Copy guidance**, **Exclude reference**.
- Avoid mystical claims, generic creative jargon, and exclamation marks.

## Do / avoid

Do:

- let real reference imagery supply texture and colour;
- use silence and alignment to make dense material feel considered;
- keep decisive foreground elements crisp;
- preserve familiar macOS interaction patterns;
- connect compiled guidance back to its evidence.

Avoid:

- beige paper as the universal background;
- blur, grain, or transparency on editable content;
- floating glass cards and broad shadows;
- decorative gradients, oversized radii, or ornamental badges;
- using orange on every control;
- tiny uppercase labels above every section;
- imitating the reference image literally instead of carrying forward its visual logic.

## Acceptance checklist

- The screen has one obvious primary action.
- Text and controls remain sharp over every atmospheric treatment.
- Body text meets 4.5:1 contrast; large text and icons meet 3:1.
- Selected, focused, disabled, empty, loading, and error states are defined.
- The layout remains usable in a resizable macOS window and with larger text.
- Reduce Motion and Increase Contrast do not break hierarchy.
- Removing any decorative element would lose a specific part of the Afterimage idea; otherwise, remove it.
