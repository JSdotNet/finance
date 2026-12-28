# Interaction Guidelines

```meta
related: [.devbook/design/design-principles.md#no-save-buttons, .devbook/design/accessibility.md, .devbook/architecture/08-crosscutting-concepts.md#persistence]
```

> Binding interaction rules for Finance, adapted from Backlog's `interaction-guidelines.md`,
> which drew on the JSdotNet design style guide. They cover:
>
> - Auto-save.
> - Undo.
> - Reordering with keyboard equivalents.
> - Entering amounts.
> - Feedback and motion.
> - Focus and selection.
> - Segmented controls and chips.
> - The empty, loading, and error states.
>
> Token names are declared in `color-scheme.md` and `typography-and-layout.md`.

## Auto-Save

```meta
related: [.devbook/design/design-principles.md#no-save-buttons, .devbook/architecture/08-crosscutting-concepts.md#persistence]
```

There is no manual save anywhere in Finance. Every edit is written to the user's data folder
automatically.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Saving: edit settles
    Saving --> Saved: file written
    Saving --> Failed: write fails
    Saved --> Saving: next edit settles
    Failed --> Saving: retry
    Saved --> Idle: quiet after a few seconds
```

A text edit settles after its debounce. A discrete change settles at once. The indicator
shows each state in the vocabulary below.

### Save Timing and Debounce

```meta
```

| Rule | Requirement |
|---|---|
| No save affordance | There MUST NOT be a Save button, menu item, or save-only keyboard gesture. |
| Text debounce | Continuous text edits MUST save on a debounce of 500 to 1000 ms after the last keystroke. |
| Debounce default | The default debounce is 750 ms. |
| Blur flush | A pending save MUST be written at once on blur, on navigation away, and when the window closes. |
| Discrete changes | A discrete change MUST save at once with no debounce. |
| No stuck state | A save unfinished after about 5 seconds MUST move to `Failed` with a retry. |
| Order | The UI updates first, then the file is written. Editing MUST NOT wait for the write. |

- **Discrete changes:** Examples are a reorder, a toggle, and a picked value.
- **No stuck state:** `Saving` never stays on screen forever.

### Optimistic UI

```meta
```

| Rule | Requirement |
|---|---|
| Immediate | The UI MUST show the change at once, before the file write completes. |
| Non-blocking | A save MUST NOT block typing, navigation, or further edits. |
| Failure | If a write fails, the change MUST be visibly flagged or rolled back, never dropped quietly. |
| Failure indicator | On a failed write the indicator MUST show `Failed`. |

### Save-State Indicator Vocabulary

```meta
```

One indicator beside what is being edited says what has been written. It stands in the head of
the card, or above the table, per `components.md#save-state`. A screen without fields shows none.
The vocabulary is fixed.

| State | Label | Icon | Colour | Meaning |
|---|---|---|---|---|
| Idle | (nothing shown) | none | none | No edit in flight. |
| Saving | `Saving…` | `loader-2`, static under reduced motion | `color-text-secondary` | A write is in progress. |
| Saved | `Saved` | `check-circle` | `color-text-secondary` | Every change is in the data folder. |
| Failed | `Couldn't save` and a Retry control | `x-circle` | `color-pill-red-ink` on `color-pill-red` | A write failed. The change is still on screen. |

Rules:

- The indicator MUST be visible without user action, and MUST NOT be a button that saves.
- `Saved` is quiet. It MUST NOT nag with a success alert, and it settles back to Idle.
- Backlog's `Offline` and `Conflict` states are not carried over. Finance has no sync of its
  own, so it has nothing to be offline from and no conflict to report.
- Announcements for each state are in `accessibility.md#save-state-announcements`.

### Undo and History

```meta
```

| Rule | Requirement |
|---|---|
| Undo available | With no save gate, undo (Ctrl+Z) and redo (Ctrl+Y or Ctrl+Shift+Z) MUST be available for edits and reorders. |
| Single steps | A reorder MUST be one undo step. Rapid keystrokes SHOULD coalesce into sensible steps. |
| Destructive actions | Deleting a record MUST be undoable, at least for the session. |
| Delete toast | The toast that confirms a delete MUST offer Undo. |
| Delete without undo | A delete with no undo MUST ask for confirmation first. |
| Consequential action | An action that changes many figures at once, such as closing a month, MUST ask for confirmation even though the person can undo it. |
| Confirmation form | A confirmation is a `components.md#dialog`. |
| Longer history | Browsing older versions is a product feature. `[TODO: clarify]` Whether Finance offers it. Session-level undo is the minimum. |

### Changes from Another PC

```meta
related: [.devbook/architecture/08-crosscutting-concepts.md#persistence]
```

OneDrive can replace a data file while Finance is open, when the user edited on another PC.
`[TODO: clarify]` How Finance shows that. The architecture has not decided how records split
across files, or how Finance detects a file changed under it. Until it has, the design rule
is the one below.

| Rule | Requirement |
|---|---|
| Never silent | When Finance reloads a record because its file changed on disk, it MUST tell the user. |
| Notice form | The notice MUST be passive, never a blocking dialog. |
| No lost edit | An unsaved local edit MUST NOT be overwritten without the user seeing it. |

## Drag-and-Drop Reordering

```meta
related: [.devbook/design/accessibility.md#keyboard-navigation, .devbook/design/design-principles.md#keyboard-first]
```

Where Finance lets the user order items in a list, the gesture follows these rules. Every
drag has a keyboard equivalent.

### Drag Affordances

```meta
```

| Rule | Requirement |
|---|---|
| Visible handle | Each reorderable row MUST expose a drag handle, the `grip-vertical` icon at `icon-md`. |
| Dense rows | On dense rows the handle MAY appear on hover or focus, but MUST be reachable by keyboard. |
| Cursor | A pointer over a handle shows a grab cursor, and grabbing while dragging. |
| Lift | On drag start, the item lifts with `shadow-md` and a `color-background-alt` tint. |
| Handle target | The handle MUST meet the 44 × 44 px target. |

### Drop Indicators

```meta
```

| Rule | Requirement |
|---|---|
| Insertion line | During a drag, an insertion line MUST show the exact drop position, drawn in `color-primary` at `border-width-2`. |
| Invalid targets | An invalid target MUST show a not-allowed cursor and no insertion line. |
| Row-wide targets | While a drag runs, each row MUST expose a drop target across its full width. |
| Before and after | The drop target is split into a "before" half and an "after" half. |
| Handle and row | The handle starts the drag, and the whole row catches the drop. |

### Keyboard-Accessible Reordering

```meta
```

Drag-and-drop alone is not accessible, so a keyboard path is mandatory.

| Rule | Requirement |
|---|---|
| Pick up | Focus the handle or row and press Space or Enter to pick it up. |
| Move | Press Arrow Up or Down to move the picked-up row. |
| Drop | Press Space or Enter to drop it. |
| Cancel | Press Escape to cancel. |
| Direct moves | Alt+Arrow Up and Alt+Arrow Down move the focused row one place without picking it up. |
| Context menu | Move to top and Move to bottom are also in the row's context menu. |
| Announcements | Every keyboard move MUST announce the new position through a live region. See `accessibility.md#reorder-announcements`. |
| Focus | After a keyboard move, focus MUST stay on the moved row. |
| Parity | Anything a drag can do, the keyboard MUST be able to do. |

### Autoscroll and Saving

```meta
```

| Rule | Requirement |
|---|---|
| Edge autoscroll | Dragging near the top or bottom edge of a scrollable list MUST scroll it toward that edge. |
| Autoscroll speed | The autoscroll speed MUST be bounded. |
| Keyboard scroll | A keyboard move MUST keep the moved row in view. |
| Saves at once | A finished reorder is a discrete change and MUST save immediately. |
| Failure | If the save fails, the order MUST visibly revert and the indicator MUST show `Failed`. |

## Entering Amounts

```meta
related: [.devbook/design/typography-and-layout.md#amounts, .devbook/design/accessibility.md#amount-announcements]
```

An amount field accepts what a person types naturally and shows the result in the one
amount format.

| Rule | Requirement |
|---|---|
| Plain text input | An amount field MUST be a text input with `inputmode="decimal"`, not a number input with spinner buttons. |
| Both separators | The field MUST accept both a comma and a full stop as the decimal separator. |
| Ignored characters | The field MUST ignore thousands separators and spaces. |
| Format on blur | On blur, the field MUST reformat its value per `typography-and-layout.md#amounts`, without the `€`. |
| Percentages | A percentage field follows the same rules, without the `%`. |
| No reformat under the caret | While focused, the field MUST NOT reformat under the caret. |
| Right-aligned | The value in an amount field MUST be right-aligned and use `font-variant-amount`. |
| Direction is explicit | Where an amount has a direction, the field MUST make it a separate, labelled choice. |
| Direction choices | The choice is money in or money out. |
| No typed minus | The user MUST NOT have to remember to type a minus sign. |
| Validation | An invalid value MUST show an inline error below the field. |
| Error style | The error uses `color-error-text` with the `x-circle` icon and text. |
| Error link | The error links to the field through `aria-describedby`. |
| Last valid value | The last valid value stays saved. |
| Precision | The field MUST NOT accept more than two decimals. |
| No silent rounding | The field MUST NOT round a typed value silently. |
| Third decimal | The field refuses the third decimal and says why. |

- **Plain text input:** Spinners change money by accident on a scroll.

## Feedback and Toasts

```meta
```

| Rule | Requirement |
|---|---|
| Non-blocking | Toasts are brief, non-blocking, and dismiss themselves. They MUST NOT take keyboard focus. |
| Placement | Toasts appear bottom-right, stacked with `spacing-sm`. At most three show at once, and the rest queue. |
| Roles | Success and info toasts use `role="status"`. Warning and error toasts use `role="alert"`. |
| Dismiss | The dismiss control MUST have an accessible name, "Dismiss notification". |
| No save toasts | Routine saves MUST NOT raise toasts. The save-state indicator covers them. Toasts are for failures and notable events. |
| Inline confirmation | For a small edit, prefer a brief inline confirmation over a toast. |

## Motion and Reduced Motion

```meta
related: [.devbook/design/typography-and-layout.md#shadows-and-elevation, .devbook/design/accessibility.md#reduced-motion]
```

Motion is for a purpose only: to show a change of state, direct attention, or give feedback.
Use the fixed tokens.

| Duration token | Value | Easing token | Value |
|---|---|---|---|
| `transition-instant` | 0ms | `ease-linear` | linear |
| `transition-fast` | 150ms | `ease-in` | cubic-bezier(0.4,0,1,1) |
| `transition-base` | 250ms | `ease-out` | cubic-bezier(0,0,0.2,1) |
| `transition-slow` | 350ms | `ease-in-out` | cubic-bezier(0.4,0,0.2,1) |
| `transition-page` | 500ms | `ease-bounce` | cubic-bezier(0.34,1.56,0.64,1) |

| Interaction | Duration | Easing |
|---|---|---|
| Hover, press, focus ring, selection | `transition-instant` | none |
| Change of screen | `transition-instant` | none |
| Dialog or drawer | `transition-instant` | none |
| Drag lift | `transition-base` | `ease-in-out` |
| Drop settle | `transition-base` | `ease-out` |
| Dropdown open | `transition-base` | `ease-out` |
| Toast or save-state enter | `transition-slow` | `ease-out` |
| Saved confirmation | `transition-base` | `ease-out` |

Rules:

- Default to `ease-in-out`. Use `ease-out` for entering elements and `ease-in` for exiting
  ones. `ease-bounce` is for positive confirmations only, never errors.
- The saved confirmation uses `ease-out`, not `ease-bounce`. Saves happen constantly and
  unprompted, and a bounce on each one is too much movement. This is Backlog's recorded
  deviation from the style guide, kept here.
- An amount MUST NOT animate its digits, such as counting up to its value. A figure that is
  moving cannot be read, and it is the one thing on screen that must be exact.
- A forecast redraws while the person types, without animation.
- Animate `transform` and `opacity`, never layout properties.
- Under reduced motion, follow `accessibility.md#reduced-motion`.

## Focus and Selection

```meta
related: [.devbook/design/accessibility.md#focus-visibility, .devbook/design/design-principles.md#low-chrome-content-first]
```

| Rule | Requirement |
|---|---|
| Visible focus | Keyboard focus MUST use a `color-border-focus` outline at `border-width-2` with a 2 px offset. |
| Focus on dark or clipped controls | The sidebar and the segmented control draw it per `accessibility.md#focus-visibility`. |
| Outline property | Use `outline`, which survives Windows contrast themes. |
| Logical order | Focus order MUST follow reading order. |
| Modal focus | Modals and drawers trap focus and return it to their trigger on close. |
| Selected row | A selected row uses a `color-primary-subtle` background. |
| Selected stripe | A selected row has a `color-primary` stripe at `border-width-4` on its leading edge. |
| Selection differs from focus | Selection MUST look different from hover and from focus. |
| Multi-select | Bulk selection shows a bar with a live count ("3 selected") and a control to clear it. |
| Select all | "Select all" shows the indeterminate state for a partial selection. |
| Entering multi-select | A list MUST NOT show selection checkboxes until the user asks for them with a Select toggle. |
| Hover is not asking | Hover or focus alone is not asking. |
| Leaving multi-select | Escape leaves selection mode from the toggle, the bulk bar, or any row. |
| Escape exception | A focused control that owns Escape for something of its own keeps it. |

## Segmented Controls and Chips

```meta
related: [.devbook/design/interaction-guidelines.md#focus-and-selection, .devbook/design/components.md#segmented-control, .devbook/design/components.md#filter-chips, .devbook/design/components.md#tabs]
```

Three components let the person pick exactly one option. What the choice changes decides
which one a screen uses.

| The choice | Component |
|---|---|
| Two or three options of one view, or of one input of a calculation | Segmented control |
| A filter over a list | Filter chips, "All" first |
| Another screen of the same group | Tabs |

| Rule | Requirement |
|---|---|
| One is always on | A segmented control or a row of chips MUST have exactly one option selected. |
| Selected state | The selected segment or chip takes the dark `color-nav-background` fill. A tab takes an underline. |
| Takes effect at once | Picking an option changes the view or the calculation with no further step. |
| Several at once | A choice of several options MUST use checkboxes, never a segmented control or chips. |
| One group | A segmented control or a row of chips is one `role="group"` with one label. |
| Not colour alone | Each option MUST expose its selected state to assistive technology. |

## Empty, Loading, and Error States

```meta
```

### Empty States

```meta
```

| Rule | Requirement |
|---|---|
| Two forms | A page without data uses the full form. A part of a card uses the inline form. See `components.md#empty-state`. |
| Structure | An icon, a title, a one-line explanation, and an action when the user can act. |
| Action | The action names what fills the place, such as "Import meter readings". |
| Variants | First use (an action to create), no results (Clear filters), error (Try again), and complete (no action needed). |
| Title | The title is a short fragment with no full stop, such as "No records yet". |
| Description | A full sentence goes in the description. |
| Copy | Calm, plain copy with no dead ends. |

### Loading States

```meta
```

| Rule | Requirement |
|---|---|
| Local is fast | The data is local, so most views SHOULD render at once. A loading state is the exception. |
| Skeletons | Use content-shaped skeletons for lists, cards, and tables. |
| Skeleton pulse | Skeletons pulse every 2 seconds and stop under reduced motion. |
| Skeleton timeout | Skeletons fall back to an error after about 10 seconds. |
| Spinner | Use a spinner for an action the user started, never as a placeholder where a skeleton fits. |
| Refresh | When refreshing a view that already shows data, keep the data visible. |
| Refresh spinner | Show an `icon-sm` spinner in the header while refreshing. |
| No placeholder amounts | While loading, an amount MUST show a skeleton, never `€ 0,00`. |

- **No placeholder amounts:** A zero that is really "not loaded" is a wrong figure.

### Error States

```meta
```

| Level | Scope | Pattern |
|---|---|---|
| Page | The whole view is unusable | A full-page error with Retry and a way back. |
| Section | One part fails | A danger alert in that section: what failed, what did not change, and Try again. See `components.md#alert`. |
| Action | An action fails | An error toast, and the control returns to a state where the user can retry. |
| Field | Validation | An inline error below the field, linked through `aria-describedby`, with colour, text, and an icon. |
| Unreadable file | A data file cannot be read | A page or section error that names the file and says the data is untouched. |

- **Unreadable file:** Finance MUST NOT overwrite a file it could not read.
