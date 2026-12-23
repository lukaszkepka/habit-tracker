# UI system

The single source of truth for how the app looks. Every value here maps to code
(see [Implementation mapping](#implementation-mapping)). Widgets never hardcode
colors, font sizes or spacing — they read them from the theme or the tokens below.

> Status: draft. Values are examples to be tuned; names and structure are what matter.

## Principles

- **Material 3**, light and dark mode, follows the system setting.
- **Calm and minimal** — one accent color; color is reserved for meaning (progress, status).
- **Progress is the hero** — the user should see "how am I doing this week" at a glance.
- **Never color alone** — every status color is paired with an icon or text.
- **Thumb-friendly** — primary actions in the lower half of the screen, tap targets ≥ 48dp.

## Colors

### Base palette

Generated with `ColorScheme.fromSeed`, so only the seed is fixed; the scheme roles
(`primary`, `surface`, `onSurface`, `outline`, `error`, ...) come from Material 3.

| Token | Value | Notes |
|---|---|---|
| Seed | `#3F6E5F` (muted teal) | Calm, not "alarm" colored |
| Dynamic color | off | Keep the brand color on Android 12+ |

Usage of scheme roles:

| Role | Used for |
|---|---|
| `surface` | Screen background |
| `surfaceContainerLow` | Cards, list sections |
| `surfaceContainerHighest` | Disabled / future day cells |
| `primary` | Primary buttons, selected nav item, today marker |
| `onSurfaceVariant` | Secondary text, captions, inactive icons |
| `outlineVariant` | Dividers, card borders |
| `error` | Form validation and real errors only — **not** for missed habits |

### Habit status colors (semantic)

App-specific colors that have no Material role. Defined in a `ThemeExtension`.

| Token | Light | Dark | Meaning | Paired icon |
|---|---|---|---|---|
| `habitDone` | `#2E7D32` | `#81C784` | Goal reached for the day/week | `check_circle` |
| `habitPartial` | `#F9A825` | `#FFD54F` | Some progress, goal not reached yet | progress ring |
| `habitMissed` | `#C62828` | `#E57373` | Period ended, goal not reached | `cancel` |
| `habitScheduled` | `#1565C0` | `#64B5F6` | Upcoming day the habit is due | `radio_button_unchecked` |
| `habitInactive` | `surfaceContainerHighest` | same | Day the habit is not active | none |
| `onHabitStatus` | `#FFFFFF` | `#000000` | Text/icon on a filled status color | — |

## Typography

Font: system default (Roboto on Android, SF on iOS). No custom font for now.
Only the Material 3 `TextTheme` styles below are used; widgets never set `fontSize`.

| Style | Size / weight | Used for |
|---|---|---|
| `headlineSmall` | 24 / 400 | Large numbers (e.g. weekly completion "5/7") |
| `titleLarge` | 22 / 400 | App bar screen title |
| `titleMedium` | 16 / 500 | Habit name, section headers, dialog titles |
| `bodyLarge` | 16 / 400 | Form inputs, main list text |
| `bodyMedium` | 14 / 400 | Descriptions, list subtitles (goal, e.g. "20 pages / day") |
| `labelLarge` | 14 / 500 | Buttons |
| `labelMedium` | 12 / 500 | Weekday letters in the week view, chips |
| `labelSmall` | 11 / 500 | Progress fraction under icons ("3/5") |

## Spacing

4-point scale. Use the named tokens, not raw numbers.

| Token | Value | Typical use |
|---|---|---|
| `xxs` | 2 | Gap between day cells |
| `xs` | 4 | Icon ↔ label |
| `s` | 8 | Between list items / cards, between chips |
| `m` | 12 | Inside compact components |
| `l` | 16 | Screen edge padding, inside cards |
| `xl` | 24 | Between sections |
| `xxl` | 32 | Top of empty states, large separations |

Standard paddings:

- Screen content: `EdgeInsets.symmetric(horizontal: l)`
- Section header: `EdgeInsets.fromLTRB(l, xl, l, s)`
- Card content: `EdgeInsets.all(l)`
- Bottom of scrollable screens: `xxl` extra so the FAB never covers the last item

## Shape and elevation

| Token | Value | Used for |
|---|---|---|
| `radiusS` | 8 | Chips, day cells, text fields |
| `radiusM` | 12 | Cards, list sections |
| `radiusL` | 28 | Bottom sheets, dialogs (M3 default) |
| `radiusFull` | 999 | Buttons, progress pills, FAB |

- Cards are **flat**: elevation 0, `surfaceContainerLow` fill, no shadow.
- Elevation only for app bar on scroll (M3 default) and FAB.
- Dividers: 1px `outlineVariant`, used sparingly — prefer spacing.

## Iconography

Material Symbols, **outlined** by default, **filled** for the selected/active state.

| Size | Use |
|---|---|
| 16 | Inline with small text |
| 24 | Default (list, app bar, nav) |
| 48 | Empty states |

Navigation icons (matches [ui_scaffold](../features/ui_scaffold.md)):

| Destination | Icon / selected |
|---|---|
| This week | `calendar_view_week_outlined` / `calendar_view_week` |
| Habits | `checklist_outlined` / `checklist` |
| Record | `add_task_outlined` / `add_task` |
| History | `history_outlined` / `history` |
| Settings (app bar) | `settings_outlined` |

Habit goal type icons:

| Goal type | Icon |
|---|---|
| yes/no | `task_alt` |
| numeric | `tag` |
| time | `timer_outlined` |

## Components

Reusable widgets live in `lib/ui/components/`. Each one uses only tokens.

### DayCell

A single day in the week view.

- Size: square, fills `1/7` of the row minus `xxs` gaps; radius `radiusS`.
- Content: weekday letter (`labelMedium`) above day number (`bodyMedium`).
- States:
  | State | Fill | Content color | Extra |
  |---|---|---|---|
  | reached | `habitDone` | `onHabitStatus` | — |
  | missed | `habitMissed` | `onHabitStatus` | — |
  | scheduled | `habitScheduled` | `onHabitStatus` | — |
  | inactive / future | `surfaceContainerHighest` | `onSurfaceVariant` | — |
  | today | any of the above | — | 2px `primary` border |
  | has logs | any | — | small dot (4px) below the number |

### HabitTile

One habit in a list (This week, Habits).

- Layout: `ListTile`-like row, padding `l` horizontal / `m` vertical.
- Leading: goal type icon (24, `onSurfaceVariant`).
- Title: habit name, `titleMedium`, max 1 line, ellipsis.
- Subtitle: goal text, `bodyMedium` `onSurfaceVariant` — e.g. "20 pages · daily", "3× per week".
- Trailing: `HabitProgressIndicator`.
- Tap: opens habit details / log entry.

### HabitProgressIndicator

Shows progress of the current period.

- Size 32×32, stroke 3.
- done → `check_circle` in `habitDone`.
- missed → `cancel` in `habitMissed`.
- in progress → circular ring, track `surfaceContainerHighest`, value `habitPartial`,
  with fraction ("2/5") in `labelSmall` under or inside it.
- not started → empty ring (track only).

### SectionHeader

- Text in `titleMedium`, `onSurfaceVariant`; optional trailing action (`TextButton`).
- Padding: section header padding from [Spacing](#spacing).

### EmptyState

- Centered column: icon 48 `onSurfaceVariant`, title `titleMedium`, one line `bodyMedium`,
  optional `FilledButton` action. Top padding `xxl`.
- Example: "No habits yet" / "Create your first habit to start tracking." / [Create habit]

### Buttons

| Type | Widget | Use |
|---|---|---|
| Primary | `FilledButton` | One per screen max — "Save", "Create habit" |
| Secondary | `OutlinedButton` | "Cancel" next to primary |
| Tertiary | `TextButton` | Inline actions, section header actions |
| Add | `FloatingActionButton` (`add`) | Create habit on Habits screen |
| Destructive | `TextButton` with `error` color | "Delete habit" — always confirmed with a dialog |

### Forms

- `TextFormField` with `OutlineInputBorder`, radius `radiusS`, label always visible.
- Vertical gap between fields: `l`.
- Choices with ≤ 3 options → `SegmentedButton` (period, goal type).
- Weekday selection → row of 7 `FilterChip`s (single letter labels).
- Time/date → `ListTile` with trailing icon opening the platform picker.
- Validation errors shown under the field in `error`; Save stays enabled and validates on press.

## Layout and navigation

- Shell: top app bar + bottom `NavigationBar` — see [ui_scaffold](../features/ui_scaffold.md).
- Top-level screens are tabs; detail / create / edit screens are **pushed full-screen pages**
  with a back arrow and the primary action in the app bar or bottom of the form.
- Quick actions (log a value for a habit) open a **centered dialog**.
- Lists scroll; app bar and navigation bar stay fixed.
- Max content width 600 on tablets/desktop, centered.

## States and feedback

| Situation | Pattern |
|---|---|
| Loading | `CircularProgressIndicator` centered; only if it takes > 300 ms |
| Empty | `EmptyState` component |
| Error loading | `EmptyState` with `error_outline` icon and "Retry" button |
| Success (saved, logged) | `SnackBar`, 3 s, optional "Undo" |
| Destructive action | `AlertDialog` with Cancel / Delete |

Motion: M3 defaults. Short transitions 150 ms, medium 300 ms, curve `easeInOutCubicEmphasized`.
Progress changes animate (ring fill, day cell color).

## Accessibility

- Tap targets ≥ 48×48dp even if the visual is smaller (day cells, chips).
- Text contrast ≥ 4.5:1; status colors are checked in both themes.
- Status is never color-only: icons in lists, `Semantics` labels on day cells
  (e.g. "Monday 24, goal reached").
- Support system text scaling up to 200% without clipping — avoid fixed heights on text.

## Implementation mapping

| Section | Code |
|---|---|
| Base palette, typography, component themes | `lib/ui/theme/app_theme.dart` → `AppTheme.light()` / `AppTheme.dark()` returning `ThemeData` |
| Habit status colors | `lib/ui/theme/habit_colors.dart` → `class HabitColors extends ThemeExtension<HabitColors>`; read via `context.habitColors` |
| Spacing, radii | `lib/ui/theme/app_tokens.dart` → `AppSpacing.l`, `AppRadius.m` |
| Icons per concept | `lib/ui/theme/app_icons.dart` → e.g. `AppIcons.goalType(GoalType)` |
| Components | `lib/ui/components/<component>.dart` |
| Theme wiring | `main.dart` → `theme: AppTheme.light(), darkTheme: AppTheme.dark(), themeMode: ThemeMode.system` |

### Rules for code

- No `Colors.*` (except `Colors.transparent`), no hex colors, no `fontSize:` in feature widgets.
- No literal paddings/radii in feature widgets — use `AppSpacing` / `AppRadius`.
- Component styling (buttons, cards, inputs, chips) is set once in `ThemeData`
  (`cardTheme`, `inputDecorationTheme`, ...), not per widget.
- A new reusable visual pattern gets an entry in [Components](#components) first, then a widget in `lib/ui/components/`.
