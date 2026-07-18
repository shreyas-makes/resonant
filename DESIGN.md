# Resonant design system — Afterimage

## Direction

Resonant is a precise Mac instrument built around visually rich references. The interface stays quiet so the images carry the atmosphere.

- **References are expressive:** imagery supplies grain, colour, haze, and personality.
- **Judgement is crisp:** text, controls, selections, and compiled output stay sharp.
- **White carries the work:** the main canvas is white, never beige or decorative.
- **Ember marks decisions:** orange is reserved for selection, focus, and meaningful state.
- **The structure is native:** use a Photos-style sidebar, canvas, and inspector.

## Colour

| Role | Value | Use |
| --- | --- | --- |
| White | `#FFFFFF` | Main reference canvas and reading surface |
| Chalk | `#F6F5EF` | Inspector and editable surfaces |
| Mist | `#E2EAE7` | Sidebar and quiet secondary regions |
| Ink | `#282A25` | Primary text and high-emphasis actions |
| Moss | `#3F4535` | Secondary text and dark image fields |
| Ember | `#CC6419` | Current selection, focus, and completion |
| Marigold | `#E39926` | Supporting image colour and selected roles |
| Straw | `#D9C8A2` | Dividers and control borders |

Rules:

- Default to Ink on White, Chalk, or Mist.
- Use Chalk on Ink or Moss.
- Use Ink, not white, on Ember or Marigold for small text.
- Keep Ember rare enough that selection remains obvious.
- Use system semantic colours for errors, warnings, and success.
- Never use decorative gradients. Gradients are allowed only as placeholders for missing reference images.

## Typography

Use sans-serif Apple system families throughout. Do not use serif fonts.

- **Titles:** SF Pro Display, bold.
- **Interface and prose:** SF Pro Text, regular or semibold.
- **Metadata:** SF Mono, used only for short source names, counts, and token values.

| Role | Size | Style |
| --- | ---: | --- |
| Compiled title | 32 pt | SF Pro Display bold |
| Screen title | 28 pt | SF Pro Display bold |
| Pane title | 24 pt | SF Pro Display bold |
| Section title | 20 pt | SF Pro Display bold |
| Body | 15 pt | SF Pro Text regular |
| Interface label | 13–14 pt | SF Pro Text medium/semibold |
| Metadata | 11–12 pt | SF Mono semibold |

Use scale, weight, and spacing—not font changes—to create hierarchy. Keep prose between 45 and 75 characters per line. Avoid all-caps except short functional metadata.

## Layout

The primary workspace uses three resizable panes:

1. **Reference sidebar:** Mist surface, compact selectable rows, add-reference action.
2. **Visual canvas:** white surface, selected image receives the most space, observation remains visible beneath it.
3. **Inspector:** Chalk surface, editable judgement, contribution picker, inclusion state.

Use a 4 pt spacing scale: `4, 8, 12, 16, 24, 32, 48`.

- Default window size: approximately 1180 × 760 pt.
- Minimum usable window: 900 × 640 pt.
- Sidebar: 220–320 pt. Inspector: 280–420 pt.
- Use continuous panes and dividers instead of floating card grids.
- Corners are 6–8 pt for compact surfaces; 12 pt maximum.
- Never combine a border with a broad shadow.

## Images

- Show imported images with `scaledToFit` on the main canvas and `scaledToFill` in thumbnails.
- Preserve the full image for inspection; crop only thumbnails.
- Do not blur or grain user references. Their source character is evidence.
- Do not place body text over busy imagery.
- Missing-image placeholders may use the reference palette but must remain visually secondary.

## Components

### Reference row

Use a thumbnail, title, contribution or excluded state, and a checkmark. Selected rows receive a full Ember outline and white fill. Excluded rows keep readable text and desaturate only the image.

### Inspector

Keep the prompt visible above a native text editor. Use a segmented picker for contribution and a labelled toggle for inclusion. Do not hide labels behind icons.

### Primary action

Use one Ink-filled action per screen: **Compile aesthetic** or **Copy guidance**. Disabled actions remain readable and explain the requirement in help text.

### Compiled guidance

Use a Mist evidence sidebar and a white reading surface. Keep principles, tokens, avoidances, and their evidence visually connected. Typography and dividers provide structure; no atmospheric decoration belongs inside long-form guidance.

## Interaction and motion

- Prefer native macOS toolbars, split views, file panels, focus rings, toggles, and segmented controls.
- Support pointer, keyboard, and VoiceOver paths.
- Use 150–220 ms ease-out transitions only for selection and feedback.
- Respect Reduce Motion and Reduce Transparency.
- Never encode state using colour alone.
- Keep minimum hit targets at 28 pt; use 32–36 pt for toolbar actions.

## Voice

Write like a calm studio assistant: direct, observant, and specific.

- **What should Resonant learn from this image?**
- **Add reference images**
- **Include in compilation**
- **Compile aesthetic**
- **Copy guidance**

Avoid mystical claims, generic creative jargon, and exclamation marks.

## Acceptance checklist

- Reference images are the strongest visual element.
- Every screen has one obvious primary action.
- Text and controls remain crisp and meet contrast requirements.
- Selected, excluded, disabled, empty, and success states remain understandable without colour.
- The three-pane layout remains usable in a resizable macOS window.
- No serif fonts, beige universal background, glass cards, broad shadows, or decorative gradients appear.
