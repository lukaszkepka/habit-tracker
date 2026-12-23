# App review 2026-12-23

The core loop works: you can create a habit, log it and see the week, and most code follows the modern design rules. The main gaps are around it: habits cannot be edited or deleted, reminders are offered but never sent, and demo habits are added on every user's first launch. Fix L 1, L 2 and UX 15 first, and L 3 before anyone outside development installs the app.

This review was done by reading the working tree, including uncommitted changes. The app was not run. Contrast ratios were calculated from the color values in the theme. Unless a path starts with `docs/`, it is relative to `habit_tracker_app/lib/`.

## User experience

### First launch: 3/10

Steps: open the app, land on This week, and see four habits with two weeks of logs that the user never entered.
Rating: a new user has to work out that the content is fake, and then cannot remove it (L 1, UX 15).

- **UX 1**: Once the demo data is gone, a new user lands on "No habits this week", which only tells them to go to the Habits tab (`this_week/this_week_page.dart:229-241`). The Habits tab and the record sheet both offer a "Create habit" button in the same situation. The text is also wrong for a user who has habits but swipes to a week before they started. Suggestion: when there are no habits at all, show "No habits yet" with a "Create habit" button that calls `createHabit`. Otherwise show "No habits were active in this week" without a button.

### Add a habit: 6/10

Steps: Habits tab, "+", type a name, optionally change period, days, goal, reminder and dates, Save, then Create in a dialog. The minimum is four taps plus typing the name.
Rating: the defaults are good and only the name is required, but there is an unneeded step and some choices are not explained.

- **UX 2**: Save opens a second dialog, "Save … and add it to your active habits?" (`create_habit/create_habit_page.dart:176-196`). Creating a habit destroys nothing, and the design rules ask for confirmation only on destructive actions. Suggestion: remove the dialog and save directly; the "created" message already gives feedback.
- **UX 3**: Going back from a partly filled form discards everything without a warning, because the page has no `PopScope` (`create_habit/create_habit_page.dart:315`). Suggestion: when a field has changed, ask "Discard this habit?" with "Keep editing" and "Discard".
- **UX 4**: Choosing Weekly disables Yes/No and silently switches the goal to Numeric (`create_habit/create_habit_page.dart:88-96`, `402-406`). Users who want "go to the gym once a week" see a grey button and no reason. The rule itself is documented. Suggestion: while Weekly is selected, show a hint under Goal: "Yes/No works only for daily habits. For once a week, use a target of 1."

### Log a yes/no habit for today: 6/10

Steps: Record, open the habit list, choose the habit, choose the answer, Save. Five taps.
Rating: the sheet is clear and safe, but five taps is a lot for the most frequent action in the app.

- **UX 5**: A habit cannot be logged from its own card. Tapping a card on This week only selects it (`this_week/week_habits_list.dart:47`), so the user must find the same habit again in the Record list. `recordActivity` already accepts `initialHabitId` (`record_activity/record_activity_sheet.dart:21`), but nothing passes it. Suggestion: add a "Log" button to each card on This week that opens the sheet with that habit selected. This saves two taps for every goal type.

### Log a numeric or time habit for today: 6/10

Steps: Record, open the habit list, choose the habit, enter the value, Save. Four taps plus typing.
Rating: the line "20 of 30 minutes logged on this day" is very helpful, but the flow has the same extra steps as yes/no habits (UX 5).

- **UX 6**: If Undo fails, the message says "Could not undo. Try again." (`record_activity/record_activity_sheet.dart:53`), but the Undo button has already gone. This affects all goal types. Suggestion: add a "Retry" action to that message.

### Log an activity for a past day: 6/10

Steps: Record, choose the habit, tap Date, pick the day, confirm, enter the value, Save.
Rating: it works and blocks invalid dates, but it ignores the day or week the user is looking at.

- **UX 7**: A user who sees a missed day on This week cannot tap it; `DayCell` has no tap handler (`ui/components/day_cell.dart:86`). Record also always starts on today, even while a past week is shown. Suggestion: make past days and today tappable, and open the record sheet with that date and the selected habit. This needs a new `initialDate` parameter on `recordActivity`.

### Check progress: 5/10

Steps: open This week, read the hero card, tap a habit card to see its days.
Rating: the week is easy to read, but "what do I still have to do today?" is not answered.

- **UX 8**: No text shows today's progress. For a daily habit the ring counts reached days in the week, so logging 15 of 30 minutes leaves it at, for example, "2/3". Only a small amber dot and, for the selected habit, a partial arc change (`core/domain/habit_progress.dart:150-152`). Suggestion: in the current week, add a line to each daily habit scheduled today, such as "Today: 15 of 30 minutes" or "Today: not logged".
- **UX 9**: For weekly habits, any fraction longer than four characters becomes a percentage, so 30 of 100 pages shows only "30%" (`ui/components/habit_progress_indicator.dart:98-101`). `docs/features/this_week.md` asks for logged / target, for example 80/100. The code should change. Suggestion: keep the percentage in the small ring and add "30 of 100 pages" to the card text.
- **UX 10**: Needs checking on a device: the day row scrolls away with the list (`this_week/this_week_page.dart:248-280`). With several habits, tapping a lower card probably changes a day row that is no longer on screen, so the tap seems to do nothing except add an outline. Suggestion: keep the day row pinned while the cards scroll.

### Browse weeks: 5/10

Steps: on This week, swipe right for past weeks and left for future ones.
Rating: swiping is simple once found, but nothing suggests it and there is no quick way back.

- **UX 11**: Swiping is the only way to change the week (`this_week/this_week_page.dart:100`). There is no hint, and after ten swipes back the user needs ten swipes to return. Flutter does not turn pages by dragging with a mouse by default, so mouse users on the web build cannot change the week that way. Suggestion: put previous and next arrow buttons beside the week range, and show a "Today" button when another week is open.

### View the habits list: 4/10

Steps: open the Habits tab and scroll.
Rating: the list is readable, but it leads nowhere and hides information the user entered.

- **UX 12**: Habit cards on this tab do nothing when tapped (`active_habits/active_habits.dart:106`), although the design rules say a tap opens details. The description typed in the form is not shown on any screen, and long names are cut to one line with no way to read the rest. Suggestion: open a habit detail page with the full name, description, goal, dates and reminder. It is also the natural place for UX 14 and UX 15.

### Correct a wrong log: 3/10

Steps: tap Undo within 3 seconds. After that, a yes/no answer can be replaced by logging the day again; a number or time cannot be corrected.
Rating: a typing mistake such as 300 instead of 30 stays forever if the user misses the short Undo.

- **UX 13**: Older numeric and time logs cannot be edited or deleted, and values below 1 are rejected, so the total cannot be lowered. The docs assign this to History, which is still a "coming soon" placeholder (`scaffold/app_shell.dart:74-77`). Notes are affected too: they are saved but never shown. Suggestion: build History with a simple list first (date, habit, value, note), with edit and delete on each log. `watchLogsBetween` and `deleteLog` already exist; editing needs a new repository method. Until then, show Undo for longer than 3 seconds.

### Edit a habit: not available

- **UX 14**: A typo in the name, a wrong target or a changed reminder cannot be fixed. `updateHabit` exists (`core/database/drift/drift_habits_repository.dart:61`), but no screen calls it. The design rules mention edit screens, but no feature document plans one. Suggestion: reuse the create form with filled-in values, opened from the detail page in UX 12. Decide first what a new target does to past weeks: today they would all be re-evaluated against it.

### End or delete a habit: not available

- **UX 15**: A habit created without an end date can never be stopped. An abandoned daily habit adds missed days every week and lowers the overall percentage. `deleteHabit` exists (`core/database/drift/drift_habits_repository.dart:84`) but is not used. The design rules describe a "Delete habit" button, but no feature document covers it. Suggestion: add "End habit", which sets the end date and keeps the history, and "Delete habit", with a dialog saying that its logs are deleted too.

### View history: not available

The tab shows "Activity history is coming soon." See UX 13.

### Reminders: not available

- **UX 16**: The create form has "Remind me to log the activity", switched on at 09:00 by default (`create_habit/create_habit_page.dart:64-65`, `419-446`), but no code sends a notification and `pubspec.yaml` has no notification package. Users will rely on a reminder that never comes. The feature is planned in `docs/project.md` and `docs/architecture.md`. Suggestion: hide the section until reminders work. When they do, ask for permission at the moment the user switches a reminder on.

### Settings: not available

The gear icon opens a "coming soon" page. This is a documented placeholder, so there is no suggestion.

### Reorder habits and see statistics: not available

`docs/project.md` plans drag-and-drop ordering, a record count and a good/ok/bad status. None are in the app; only `reorderHabits` exists in the repository. This is planned work, so there is no suggestion.

## UI improvements

- **UI 1**: Selected weekday chips are hard to read in dark mode. The theme sets the selected text color through `secondaryLabelStyle` (`ui/theme/modern_theme.dart:193`), but Flutter's `FilterChip` never reads that property. The label stays near-white on mint, about 1.9:1, while the design rules require 4.5:1. All seven chips are selected by default. Change: give `labelStyle` a `WidgetStateColor` that returns `onPrimary` when selected, and remove `secondaryLabelStyle`.
- **UI 2**: Accent text in light mode misses the 4.5:1 rule. White on `primary` `#11977C` (main buttons) is about 3.7:1, `primary` text on the background (today's letter) about 3.4:1, and the `habitMissed` day number on its tint about 3.4:1 (`ui/theme/modern_theme.dart:47`, `ui/theme/habit_colors.dart:47`). Change: darken light `primary`, `habitDone` and `habitMissed` in both the design document and the code until each pair reaches 4.5:1.
- **UI 3**: Days without a status use `onSurfaceVariant` at 50% (`ui/components/day_cell.dart:65-68`), about 2.3:1 in dark mode and 2:1 in light. Selecting a weekly habit makes all seven day numbers this faint, today included. The design document contradicts itself here: it asks for both 50% and 4.5:1. Change: use full `onSurfaceVariant`, and update the DayCell table in the document.
- **UI 4**: The small week dots show reached, partial and missed with color only; all three are filled 8px circles (`ui/components/week_dots.dart:31-37`). This breaks the "never color alone" rule and is hard for color-blind users. Change: give each status its own shape, such as filled for reached, half-filled for partial and a cross for missed.
- **UI 5**: Weekly habits get a day display that says nothing. Their card always shows seven inactive dots, even on days with logs (`this_week/week_habits_list.dart:49`), and screen readers announce every day as "not scheduled" (`ui/components/day_cell.dart:48`). Change: for weekly habits, mark the days that have logs in the dots, and announce "logged" or "nothing logged".
- **UI 6**: The hero card's number and percentage cover all habits, but its rings show only the first three, in shades of one color with no labels (`this_week/this_week_page.dart:258-268`). Users cannot tell which ring is which, and a fourth habit never appears. The docs disagree: `docs/ui_system/ui_system_modern.md` asks for up to three rings, `docs/todos/todos.md` for one joined ring. Change: follow the todo and draw one ring with the overall percentage, then update the design document.
- **UI 7**: Weeks other than the current one are still labelled as this week: the app bar title, the hero caption and its screen reader text never change (`scaffold/app_shell.dart:50`, `this_week/this_week_page.dart:254-257`). Change: use "this week" only for the current week and "in this week" with the visible date range elsewhere; rename the title to "Week" when another week is open.
- **UI 8**: Dates appear in three formats: "2026-12-23" on the Habits tab and create form, "Wed, Dec 23" in the record sheet, and "21 – 27 Dec 2026" on This week. The reminder time is always 24-hour, while the picker follows the device. The date function is also copied (`active_habits/active_habits.dart:14`, `create_habit/create_habit_page.dart:8`). Change: put date and time formatting in one shared file, use a readable format such as "23 Dec 2026" everywhere, and use `TimeOfDay.format(context)` for times.
- **UI 9**: Some goal texts read badly (`core/domain/habit_progress.dart:178-199`): "Do not use social media" has the goal "Don't do daily", and a target of 1 gives "1 minutes a day". Change: use "Every day" or "On Tue, Thu" for "Yes" habits, "Avoid every day" or "Avoid on Tue, Thu" for "No" habits, and "1 minute" for a single minute.
- **UI 10**: Loading errors show the raw exception to the user (`active_habits/active_habits.dart:73`, `this_week/this_week_page.dart:91` and `225`, `record_activity/record_activity_sheet.dart:204`), while failed saves show a friendly sentence. Change: show "Something went wrong. Try again." and write the exception to the log.
- **UI 11**: Time entry behaves differently in two forms. The record sheet treats an empty field as 0, allows 90 minutes and explains the error (`record_activity/activity_value_fields.dart:45-47`, `119-123`). The create form rejects both with "Invalid time", shown under Hours even when Minutes is wrong (`create_habit/create_habit_page.dart:271-285`). Change: use one shared time input with the record sheet's rules. For daily goals, also reject more than 24 hours, which the create form accepts today.
- **UI 12**: Needs checking on a device: the design asks for one row of seven weekday chips, but each takes at least 48dp plus an 8dp gap, 384dp in total (`create_habit/create_habit_page.dart:213-215`). A 360dp phone has 328dp available, so Sunday should wrap onto a second line. Change: put the chips in a `Row` with `Expanded` children and no extra gap.
- **UI 13**: Needs checking on a device: the "created" and "logged" messages belong to the outer scaffold, while the "+" button belongs to an inner one (`active_habits/active_habits.dart:60-66`). The message probably covers the button for 3 seconds. Change: move the button to the `AppShell` scaffold, shown only on the Habits tab, so Flutter moves it up.
- **UI 14**: The card glow is much smaller than designed. The document asks for about 70% of the card width, but `radius: 0.7` in `RadialGradient` is relative to the shortest side, the height on these cards (`ui/components/app_card.dart:56-60`). Change: calculate the radius from the card width with a `LayoutBuilder`, or accept the smaller glow and correct the document.
- **UI 15**: Some styling code is unused or in the wrong place. Nothing uses `AppTheme` (`ui/theme/app_theme.dart`), and because it shares the modern spacing and radius tokens, it no longer matches `docs/ui_system/ui_system.md` either. `AppMotion.loadingDelay`, `AppIcons.more`, `AppIcons.done` and `AppIcons.scheduled` are also unused. The hero ring's colors and sizes are set in feature code (`this_week/this_week_page.dart:203-204`, `259-260`), which the rules forbid. Change: delete `AppTheme` and the unused tokens if you are keeping the modern look, and move the hero ring styling into `ui/components/`.
- **UI 16**: The app has three names: "habit_tracker_app" under the Android icon (`habit_tracker_app/android/app/src/main/AndroidManifest.xml:3`), "Habits App" on iOS and "Habits" in `main.dart:30`. Change: use "Habits" in all three.

## Logic

- **L 1** (high): Demo habits are added for real users. `main()` always calls `seedDatabase`, in release builds too, whenever there are no habits (`main.dart:17`, `core/database/database_seeder.dart:135-139`). Example: a new user installs the app and sees "Practice guitar" and three other habits with invented logs; the app should start empty. Once deleting exists (UX 15), removing the last habit would bring them back at the next start. Change: seed only in debug builds, behind an explicit flag such as `--dart-define=SEED=true`.
- **L 2** (high): The week and the day do not move forward while the app stays in memory. The current week is calculated once, when the page is created (`this_week/this_week_page.dart:59`), and the tab is kept alive. "Today" is recalculated only when the page happens to rebuild (`this_week/this_week_page.dart:165`), and nothing reacts to midnight or to the app being reopened. Example: the user opens the app on Sunday and returns to it on Monday. "This week" still shows last week, and a new log for Monday does not appear on it. Change: keep today's date in state, refresh it when the app resumes and at midnight, and move to the new week if the user was viewing the current one.
- **L 3** (high): Any database version change deletes all user data. `onUpgrade` drops every table and creates them again (`core/database/drift/app_database.dart:33-38`). The comment calls this a pre-release choice, but nothing prevents it from shipping. Example: a released app is updated from schema 2 to 3, and all habits and logs disappear without a message. Change: before the first release, replace this with step-by-step drift migrations, and keep the reset only for debug builds.
- **L 4** (medium): While a week's logs are loading, the page treats them as empty instead of showing a loading state (`this_week/this_week_page.dart:170`). Past weeks are first calculated as missed and then change to reached. The indicator reads that change as a goal just achieved and triggers the pulse and vibration (`ui/components/habit_progress_indicator.dart:38-46`). Example: swiping to a successful past week briefly shows 0% and crosses, then vibrates, although nothing was logged. Change: show skeleton cards until `snapshot.hasData` is true.
- **L 5** (medium): Weekly habits need the full target even in weeks they only partly cover (`core/domain/habit_progress.dart:152`). Daily habits do not have this problem, because only days inside the range count. The docs do not define this case. Example: "Read 100 pages a week" is created on Sunday 20 December. On Monday, the week of 14 December is marked as missed, although the user had one day. The last week before an end date has the same problem. Change: do not judge partly covered weeks as missed. Show their progress, leave them out of the overall result unless the target is reached, and document the rule.
- **L 6** (medium): A daily habit with no scheduled days in a week counts as a success. With a target of 0, `done >= target` is true and the fraction is 1 (`core/domain/habit_progress.dart:91-92`, `154-158`). Example: a "Tue, Thu" habit is created on Friday 18 December. That week the card says "0/0" while the hero card says "0/1" and "100%". The following week it gets a green check for a week with nothing to do. Change: add a "not applicable" outcome for a target of 0, show "Starts next week" or "No days this week", and leave the habit out of the hero numbers.
- **L 7** (medium): Changing the time zone can move habits and logs to another day. Start dates, end dates and log times are stored as exact moments and read back in the current zone (`core/database/drift/tables/habit_definitions.dart:30-31`, `core/database/drift/tables/habit_logs.dart:13`). Example: a daily habit starts on Monday 21 December at 00:00 in Warsaw. In London this reads as Sunday 20 December at 23:00, so the habit appears in the previous week with one missed day. Its end date also moves one day earlier, and late-evening logs move to the next day when travelling east. Change: store start date, end date and the log's day as plain dates (`YYYY-MM-DD`), use them for all calculations, and keep `loggedAt` only as extra information.
- **L 8** (medium): If creating a habit fails, the form's content is lost without a message. The page closes first, and the save that follows has no error handling (`create_habit/create_habit_flow.dart:13-21`). A long name is enough: the database allows 100 characters (`core/database/drift/tables/habit_definitions.dart:8`), but the form has no limit (`create_habit/create_habit_page.dart:357-367`). Example: the user enters a 120-character name and presses Create. The form closes and no habit appears. Change: limit the name to 100 characters in the form, and save before closing the page, keeping it open with an error on failure, as the record sheet does.
- **L 9** (low): A database error at startup leaves the user without any screen. `main()` waits for `seedDatabase`, which opens the database, before `runApp` and does not catch errors (`main.dart:16-19`). Example: the database file is damaged or cannot be opened; the app stays on the launch screen, and the existing "Could not load habits" page with Retry is never reached. Change: call `runApp` first, and run debug seeding afterwards inside a `try/catch`.
- **L 10** (low): The Habits tab is documented as the list of active habits, but shows every habit, including ended and future ones (`active_habits/active_habits.dart:50-52`). The end date is not shown. Example: a habit that ended in October looks the same as a current one, and one starting on 10 January 2027 already says "Started 2027-01-10". Change: group the list into Active, Upcoming and Ended, and show "Starts" or "Ended" with the date.
- **L 11** (low): A log from the day before the week is assigned to Monday. For that day the calculation is `(-24 + 12) ~/ 24`, which Dart rounds to 0 instead of -1 (`core/domain/habit_progress.dart:109-111`). Current callers load only one week of logs, so stored results are correct, but changing the date in the record sheet can briefly combine old logs with a new week. Example: any future caller that passes a longer list of logs, such as History, would count Sunday's log on Monday. Change: use `((hours + 12) / 24).floor()`.

## Ideas

- **I 1**: Backup and restore. Export all habits and logs to a file and import them again. The app has no account or sync by design, so a file is the only backup the user can control when changing phones.
- **I 2**: Skip a day or pause a habit. Mark days as "skipped" for illness or holidays so they do not count as missed. Daily habits currently punish every absence, which is a common reason to give up on a tracker.
- **I 3**: "At most" goals. Let numeric and time habits have an upper limit, such as "at most 2 coffees a day" or "at most 60 minutes of games". "No" habits cover only complete avoidance, so users who want to cut down have no suitable goal type.
