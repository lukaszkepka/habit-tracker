# UI system — Modern (dark dashboard)

An alternative look for the app, based on [modern.jpg](modern.jpg): a dark, card-based
"dashboard" style with a single mint/teal accent, big bold numbers and rings/sparklines
as the main visuals. Same structure and rules as [ui_system.md](ui_system.md) — every value
maps to code (see [Implementation mapping](#implementation-mapping)). Widgets never hardcode
colors, font sizes or spacing — they read them from the theme or the tokens below.

> Status: draft. Values are sampled from the reference image and need tuning on device;
> names and structure are what matter. Token names match `ui_system.md` wherever possible
> so the two themes can be swapped.

## Principles

- **Material 3, dark-first** — dark is the designed theme; light is a derived fallback
  that keeps the same accent and shapes. Follows the system setting.
- **Floating cards on near-black** — content lives in rounded, slightly lighter cards;
  depth comes from surface tone and soft shadow, not borders.
- **One accent: mint teal** — used for progress, selection and the "today" marker.
  Other hues appear only as small tinted icon tiles (per-habit color) and corner glows.
- **Numbers are the hero** — weekly totals and streaks are large, bold figures with a
  small muted caption under them ("5/7 · this week").
- **Visual progress** — rings, bars and sparklines instead of tables of values.
- **Never color alone** — every status color is paired with an icon, a number or text.
- **Thumb-friendly** — primary actions in the lower half of the screen, tap targets ≥ 48dp.

## Colors

### Base palette

Built from `ColorScheme.fromSeed` with the roles below **overridden** so the surfaces
match the reference (the seed-generated dark surfaces are too blue/green-tinted).

| Token | Value | Notes |
|---|---|---|
| Seed | `#1FC7A5` (mint teal) | Accent in rings, selected date, progress bars |
| Dynamic color | off | Keep the accent on Android 12+ |
| Brightness | dark (primary), light (derived) | |

Scheme role overrides:

| Role | Dark | Light | Used for |
|---|---|---|---|
| `surface` | `#0E0E11` | `#F4F5F7` | Screen background (near-black) |
| `surfaceContainerLow` | `#1A1A1F` | `#FFFFFF` | Cards, list sections |
| `surfaceContainer` | `#202026` | `#F0F1F4` | Nested cards, bottom sheets, nav bar |
| `surfaceContainerHigh` | `#2A2A31` | `#E6E8EC` | Chips, pills, text fields |
| `surfaceContainerHighest` | `#34343C` | `#DADDE2` | Ring/bar tracks, disabled / future day cells |
| `primary` | `#1FC7A5` | `#11977C` | Progress fill, selected nav item, today marker, primary buttons |
| `onPrimary` | `#04211B` | `#FFFFFF` | Text/icon on `primary` |
| `onSurface` | `#F2F2F5` | `#16161A` | Main text, big numbers |
| `onSurfaceVariant` | `#8B8B96` | `#6B6B76` | Captions, secondary text, inactive icons, axis labels |
| `outlineVariant` | `#2C2C33` | `#E1E3E7` | Rare dividers, chart grid lines |
| `error` | `#FF6B6B` | `#D93F3F` | Form validation and real errors only — **not** for missed habits |

### Accent tints (habit colors)

Each habit picks one tint. It is used for the **icon tile** (rounded square behind the
habit icon) and the soft corner glow on its card — never for text.

| Token | Value | Tile fill | Glow |
|---|---|---|---|
| `tintTeal` | `#1FC7A5` | solid | 24% alpha |
| `tintAmber` | `#F5A524` | solid | 24% alpha |
| `tintCoral` | `#E8604C` | solid | 24% alpha |
| `tintViolet` | `#8B6CF0` | solid | 24% alpha |
| `tintBlue` | `#3D8BFD` | solid | 24% alpha |
| `tintPink` | `#EC6FA9` | solid | 24% alpha |
| `tintGreen` | `#45B054` | solid | 24% alpha |
| `tintBrown` | `#A5714F` | solid | 24% alpha |
| `tintCyan` | `#22B5DB` | solid | 24% alpha |
| `tintOrange` | `#F27A1A` | solid | 24% alpha |
| `tintIndigo` | `#4C55D9` | solid | 24% alpha |
| `tintLime` | `#93BC2B` | solid | 24% alpha |
| `tintMagenta` | `#C548D1` | solid | 24% alpha |
| `tintSlate` | `#6E8198` | solid | 24% alpha |
| `tintYellow` | `#D1AE12` | solid | 24% alpha |
| `tintCrimson` | `#C42B50` | solid | 24% alpha |
| `tintForest` | `#26794F` | solid | 24% alpha |
| `tintNavy` | `#2A5B9E` | solid | 24% alpha |
| `tintPlum` | `#86407F` | solid | 24% alpha |
| `tintOlive` | `#7C7D32` | solid | 24% alpha |
| `onTint` | `#FFFFFF` | icon on tile | — |

Glow = `RadialGradient` from the card's top-right (or bottom-right) corner,
tint at the alpha above → transparent, radius ≈ 70% of card width.

### Habit status colors (semantic)

App-specific colors that have no Material role. Defined in a `ThemeExtension`.
Done reuses the accent so "progress" always reads as mint.

| Token | Dark | Light | Meaning | Paired icon |
|---|---|---|---|---|
| `habitDone` | `#1FC7A5` | `#11977C` | Goal reached for the day/week | `check_circle` |
| `habitPartial` | `#F5A524` | `#C77F0A` | Some progress, goal not reached yet | progress ring + fraction |
| `habitMissed` | `#E8604C` | `#C8432F` | Period ended, goal not reached | `cancel` |
| `habitScheduled` | `#3A3A43` + 1.5px `onSurfaceVariant` ring | `#E6E8EC` + ring | Upcoming day the habit is due | `radio_button_unchecked` |
| `habitInactive` | `surfaceContainerHighest` @ 50% | same | Day the habit is not active | none |
| `onHabitStatus` | `#0E0E11` | `#FFFFFF` | Text/icon on a filled status color | — |

## Typography

Font: **Poppins** (geometric sans, matches the rounded bold numerals in the reference),
bundled via `google_fonts` or as an asset. Fallback: system default.
Only the Material 3 `TextTheme` styles below are used; widgets never set `fontSize`.
Numbers use `FontFeature.tabularFigures()` so counters don't jitter when animating.

| Style | Size / weight | Used for |
|---|---|---|
| `displaySmall` | 36 / 700 | Hero number on a stat card (e.g. weekly "28", streak "12") |
| `headlineSmall` | 24 / 700 | Card numbers (e.g. "5/7", "600") |
| `titleLarge` | 22 / 600 | App bar screen title |
| `titleMedium` | 16 / 600 | Habit name, section headers, dialog titles |
| `bodyLarge` | 16 / 400 | Form inputs, main list text |
| `bodyMedium` | 14 / 400 | Descriptions, list subtitles (goal, e.g. "20 pages / day") |
| `bodySmall` | 12 / 400 | Muted caption under a number ("43% this week"), `onSurfaceVariant` |
| `labelLarge` | 14 / 600 | Buttons |
| `labelMedium` | 12 / 500 | Short weekday names, chips, chart axis labels |
| `labelSmall` | 11 / 600 | Fraction / percent inside rings ("3/5", "52%") |

Caption pattern: a percentage or delta in `onSurface` bold followed by text in
`onSurfaceVariant` — e.g. **"43%"** "this week".

## Spacing

4-point scale (same tokens as `ui_system.md`). Cards are roomier than in the default theme.

| Token | Value | Typical use |
|---|---|---|
| `xxs` | 2 | Number ↔ caption |
| `xs` | 4 | Icon ↔ label, gap between day cells |
| `s` | 8 | Between chips |
| `m` | 12 | Between cards in a list / grid |
| `l` | 16 | Screen edge padding |
| `xl` | 20 | Inside cards |
| `xxl` | 32 | Between sections, top of empty states |

Standard paddings:

- Screen content: `EdgeInsets.symmetric(horizontal: l)`
- Section header: `EdgeInsets.fromLTRB(l, xxl, l, m)`
- Card content: `EdgeInsets.all(xl)`
- Bottom of scrollable screens: `xxl` extra so the FAB / nav bar never covers the last item

## Shape and elevation

| Token | Value | Used for |
|---|---|---|
| `radiusS` | 12 | Icon tiles, day cells, text fields, chips |
| `radiusM` | 20 | Cards, list sections |
| `radiusL` | 28 | Bottom sheets, dialogs, large stat cards |
| `radiusFull` | 999 | Buttons, pills, progress bars, FAB, selected-date dot |

- Cards: elevation 0 in M3 terms, `surfaceContainerLow` fill, **no border**, plus a soft
  shadow `BoxShadow(color: #000000 @ 40%, blurRadius: 24, offset: (0, 8))` in dark;
  `#000000 @ 6%` in light.
- Optional corner glow (see [Accent tints](#accent-tints-habit-colors)) on habit/stat cards.
- FAB: `primary` fill, circular, shadow tinted with `primary` @ 35%.
- Dividers: avoid. Separate with spacing and surface tone; chart grid lines only.

## Iconography

Material Symbols **Rounded**, outlined by default, **filled** for the selected/active state.
Stroke-heavy icons sit inside an icon tile when they represent a habit.

| Size | Use |
|---|---|
| 16 | Inline with small text, trailing `more_vert` on cards |
| 20 | Inside icon tiles (tile is 40×40, `radiusS`, `tint*` fill) |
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

Habit icons (picked by the user; `check`, `number` and `timer` are the goal type icons):

| Habit icon | Icon |
|---|---|
| check | `task_alt_rounded` |
| number | `tag_rounded` |
| timer | `timer_outlined` |
| book | `menu_book_outlined` |
| write | `edit_note_rounded` |
| study | `school_outlined` |
| language | `translate_rounded` |
| code | `code_rounded` |
| music | `music_note_outlined` |
| art | `palette_outlined` |
| dumbbell | `fitness_center_rounded` |
| run | `directions_run_rounded` |
| walk | `directions_walk_rounded` |
| bike | `directions_bike_rounded` |
| swim | `pool_rounded` |
| meditation | `self_improvement_rounded` |
| sleep | `bedtime_outlined` |
| water | `water_drop_outlined` |
| food | `restaurant_rounded` |
| coffee | `coffee_outlined` |
| medication | `medication_outlined` |
| heart | `favorite_border_rounded` |
| noSmoking | `smoke_free_rounded` |
| noPhone | `phonelink_erase_rounded` |
| cleaning | `cleaning_services_outlined` |
| plant | `local_florist_outlined` |
| pet | `pets_rounded` |
| people | `people_outline_rounded` |
| work | `work_outline_rounded` |
| money | `savings_outlined` |

## Components

Reusable widgets live in `lib/ui/components/`. Each one uses only tokens.

### StatCard

The signature component — a dark card with a big number.

- Fill `surfaceContainerLow`, radius `radiusM`, padding `xl`, card shadow, optional glow.
- Top-left: `HabitIconTile` (optional). Top-right: `more_vert` 16 `onSurfaceVariant` (optional).
- Body: value in `headlineSmall` (or `displaySmall` for the hero card),
  caption in `bodySmall` below with `xxs` gap.
- Trailing / bottom: one visual — `ProgressRing`, `ProgressBar`, `HabitBars` or `Sparkline`.
- Example: "5/7" · "**71%** this week" · ring.

### HabitIconTile

- 40×40, radius `radiusS`, fill = habit `tint*`, icon 20 `onTint` (habit icon).

### DayCell

A single day in the week view (styled like the calendar in the reference).

- Size: circle, 36dp visual inside a 48dp tap target; `xs` gap.
- Content: short weekday name ("Mon"; `labelMedium`, `onSurfaceVariant`, text scale up to 1.3) **above** the circle,
  day number (`labelLarge`) inside.
- States:
  | State | Fill | Content color | Extra |
  |---|---|---|---|
  | reached | `habitDone` | `onHabitStatus` | — |
  | partial | transparent | `onSurface` | 2px arc in `habitPartial` showing fraction |
  | missed | `habitMissed` @ 20% | `habitMissed` | — |
  | scheduled | transparent | `onSurface` | 1.5px `onSurfaceVariant` ring |
  | inactive / future | transparent | `onSurfaceVariant` @ 50% | — |
  | today | any of the above | — | weekday name in `primary`, bold |
  | has logs | any | — | 4px `primary` dot below the circle |

### HabitTile

One habit in a list (This week, Habits) — rendered as a card, not a flat row.

- Card: `surfaceContainerLow`, radius `radiusM`, padding `l`, gap `m` between tiles.
- Leading: `HabitIconTile`.
- Title: habit name, `titleMedium`, max 1 line, ellipsis.
- Subtitle: goal text, `bodySmall` `onSurfaceVariant` — e.g. "20 pages · daily", "3× per week".
- Trailing: `HabitProgressIndicator`.
- Optional bottom row: 7 mini dots for the week (8px, status colors).
- Tap: opens habit details / log entry.

### HabitProgressIndicator / ProgressRing

Shows progress of the current period.

- Size 44×44, stroke 5, **rounded stroke caps**; track `surfaceContainerHighest`.
- done → full ring in `habitDone` with `check` 20 inside.
- missed → `cancel` in `habitMissed`.
- in progress → value arc in `primary` (or `habitPartial` once period is almost over),
  fraction/percent in `labelSmall` centered inside.
- not started → track only.

### HabitBars

Progress of several habits side by side (hero card on This week).

- One vertical bar per habit: 12×96, radius `radiusFull`, track `surfaceContainerHighest`,
  fill in the habit tint, from the bottom.
- Small `HabitIconTile` (28×28, icon 16) centered below each bar, gap `s`.
- Gap `s` between habits, right aligned. Always one row: icons and gaps shrink when out of space.
- Takes the right 2/3 of the card, the texts the left 1/3.
- Selected habit: glow in the habit tint around the bar and the icon. On selection a light band sweeps once from the bottom to the top (900 ms), disabled with "reduce motion".

### ProgressBar

- Height 6, radius `radiusFull`, track `surfaceContainerHighest`, fill `primary`.
- Used in StatCards for "X of goal" values.

### Sparkline / TrendChart

- Smooth curve (`cubic` interpolation), stroke 2, `onSurface` (or habit tint), no fill
  for sparklines; trend charts may use a gradient fill tint @ 40% → 0%.
- Highlighted point: 10px circle, `surface` fill + 2px `onSurface` stroke, value label above.
- Axis labels: `labelMedium` `onSurfaceVariant`; no axis lines, grid lines `outlineVariant`.

### Timeline (History)

- Vertical line 2px `outlineVariant`; nodes are 14px circles with `surface` fill and
  2px `onSurface` stroke; label in a pill (`surfaceContainerHigh`, `radiusFull`) beside it.

### SectionHeader

- Text in `titleMedium`, `onSurface`; optional trailing action (`TextButton`, `primary`).
- Padding: section header padding from [Spacing](#spacing).

### EmptyState

- Centered column: icon 48 `onSurfaceVariant` in a 88px circle (`surfaceContainer`),
  title `titleMedium`, one line `bodyMedium` `onSurfaceVariant`,
  optional `FilledButton` action. Top padding `xxl`.
- Example: "No habits yet" / "Create your first habit to start tracking." / [Create habit]

### Buttons

| Type | Widget | Use |
|---|---|---|
| Primary | `FilledButton` (`primary`, pill) | One per screen max — "Save", "Create habit" |
| Secondary | `FilledButton.tonal` (`surfaceContainerHigh`) | "Cancel" next to primary |
| Tertiary | `TextButton` (`primary`) | Inline actions, section header actions |
| Add | `FloatingActionButton` (`add`, circular, glow shadow) | Create habit on Habits screen |
| Destructive | `TextButton` with `error` color | "Delete habit" — always confirmed with a dialog |

### Forms

- `TextFormField` **filled** (`surfaceContainerHigh`), no border, radius `radiusS`;
  focused state adds 1.5px `primary` border. Label always visible.
- Vertical gap between fields: `l`.
- Choices with ≤ 3 options → `SegmentedButton` styled as pills (period, goal type).
  Exception: the language → filled dropdown field, each option with a 24×16 flag (`LanguageFlag`)
  before its name.
- Weekday selection → wrapping row of 7 pill `FilterChip`s (three letter labels: Mon, Tue, Wed), selected = `primary` fill.
- Habit color and icon → two equal fields side by side (`surfaceContainerHigh`, radius `radiusS`):
  current swatch / icon tile, label, name of the value and `expand_more` (rotated when open).
  Tapping a field expands its options below both fields; only one is open at a time.
- Habit color options → wrapping rows of `tint*` swatches (32px circles, 48dp tap target), selected has
  2px `onSurface` ring and a check in `onTint`.
- Habit icon options → wrapping rows of 40×40 tiles (radius `radiusS`, 48dp tap target) in
  `surfaceContainerHighest` with an `onSurfaceVariant` icon; selected looks like `HabitIconTile`
  with a 2px `onSurface` ring.
- Time/date → `ListTile` with trailing icon opening the platform picker.
- Validation errors shown under the field in `error`; Save stays enabled and validates on press.

## Layout and navigation

- Shell: top app bar (transparent, no elevation, title `titleLarge`) + bottom `NavigationBar`
  on `surfaceContainer`, indicator pill in `primary` @ 20% — see [ui_scaffold](../features/ui_scaffold.md).
- This week screen leads with a hero `StatCard` ("45%" · "of your weekly goals" · "1 of 4 habits completed"
  + `HabitBars` on the right), then the week `DayCell` row and the section header, all pinned, then scrolling `HabitTile` cards.
- Top-level screens are tabs; detail / create / edit screens are **pushed full-screen pages**
  with a back arrow and the primary action in the app bar or bottom of the form.
- Quick actions (log a value for a habit) open a **centered dialog** (`surfaceContainer`, `radiusL`).
- Stat cards may sit in a 2-column grid (gap `m`) when there are several metrics.
- Lists scroll; app bar and navigation bar stay fixed.
- Max content width 600 on tablets/desktop, centered.

## States and feedback

| Situation | Pattern |
|---|---|
| Loading | Skeleton cards (`surfaceContainerLow` with shimmer); spinner only for actions > 300 ms |
| Empty | `EmptyState` component |
| Error loading | `EmptyState` with `error_outline` icon and "Retry" button |
| Success (saved, logged) | Floating `SnackBar` on `surfaceContainerHigh`, `radiusM`, 3 s, optional "Undo" |
| Goal reached | Ring completes with a short scale pulse + light haptic |
| Destructive action | `AlertDialog` with Cancel / Delete |

Motion: M3 defaults. Short transitions 150 ms, medium 300 ms, curve `easeInOutCubicEmphasized`.
Rings, bars and numbers animate from the previous value (numbers count up, 400 ms).

## Accessibility

- Tap targets ≥ 48×48dp even if the visual is smaller (day cells, chips, `more_vert`).
- Text contrast ≥ 4.5:1 — check `onSurfaceVariant` on `surfaceContainerLow` especially;
  captions must not go dimmer than `#8B8B96` in dark.
- Status is never color-only: icons and fractions in rings, `Semantics` labels on day cells
  (e.g. "Monday 24, goal reached") and on charts (summary text).
- Glows and shadows are decorative — nothing relies on them.
- Support system text scaling up to 200% without clipping — avoid fixed heights on text;
  big numbers may wrap the caption below instead of shrinking.
- Respect "reduce motion": disable count-up and pulse, keep instant value changes.

## Implementation mapping

| Section | Code |
|---|---|
| Base palette, typography, component themes | `lib/ui/theme/modern_theme.dart` → `ModernTheme.dark()` / `ModernTheme.light()` returning `ThemeData` |
| Habit status colors | `lib/ui/theme/habit_colors.dart` → `HabitColors` `ThemeExtension`, with `HabitColors.modernDark` / `.modernLight` |
| Accent tints | `lib/core/domain/habit_appearance.dart` → `enum HabitTint`; `lib/ui/theme/habit_tints.dart` → `HabitTints` `ThemeExtension` for values |
| Spacing, radii, shadows | `lib/ui/theme/app_tokens.dart` → `AppSpacing.l`, `AppRadius.m`, `AppShadows.card` (values per theme) |
| Icons per concept | `lib/ui/theme/app_icons.dart` → e.g. `AppIcons.habit(HabitIcon)` |
| Components | `lib/ui/components/<component>.dart` (`stat_card.dart`, `progress_ring.dart`, `sparkline.dart`, ...) |
| Theme wiring | `main.dart` → `theme: ModernTheme.light(), darkTheme: ModernTheme.dark(), themeMode: ThemeMode.system` |

### Rules for code

- No `Colors.*` (except `Colors.transparent`), no hex colors, no `fontSize:` in feature widgets.
- No literal paddings/radii/shadows in feature widgets — use `AppSpacing` / `AppRadius` / `AppShadows`.
- Component styling (buttons, cards, inputs, chips, nav bar) is set once in `ThemeData`
  (`cardTheme`, `inputDecorationTheme`, `navigationBarTheme`, ...), not per widget.
- Charts and rings are custom painters in `lib/ui/components/`; feature code passes values, never colors.
- A new reusable visual pattern gets an entry in [Components](#components) first, then a widget in `lib/ui/components/`.
