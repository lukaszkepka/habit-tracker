# Description

Displays the selected week, the joined progress of its habits and the list of habits active in that week. It's the default screen on app start and opens on the current week.

User can switch the week by swiping left or right, without a limit (also to the future weeks).

# Components

From top to bottom. All of them scroll together.

## Week range

The first and the last day of the selected week, e.g. "21 – 27 December 2026". The month and the year of the first day are displayed only if they differ from the last day, e.g. "28 December 2026 – 3 January 2027".

## Summary card

Joined progress of all habits active in the selected week:
- Number of habits that reached their goal / all active habits, e.g. "1/4"
- Overall progress with the text "this week", e.g. "43% this week". It's the average progress of all active habits
- Vertical progress bars to the right of the texts, one for each active habit, in the same order as on the list:
    - The bar fills from the bottom with the progress of the habit in the selected week, in the color of the habit. A habit without any progress has an empty bar
    - Below the bar there is the icon of the habit, on the color of the habit, the same as on the list but smaller
    - If the bars don't fit in one row, they continue in the next one

The bars are only informational, tapping them does nothing.

## Week view

Contains 7 days (Monday to Sunday) with the first letter of the day of week and the day of the month. The letter of the current day is always highlighted.

Each day shows the status for the selected habit. The statuses apply only to the scheduled days of daily habits (all days or specified days, between the habit start and end date):
- Goal reached: filled with green
- Goal not reached, day in the past: light red with a red number
- Goal not reached, today or in the future, something is logged: amber arc showing the part of the goal that is done
- Goal not reached, today or in the future, nothing is logged: outlined circle

Other days, and all days of weekly habits, have a dimmed number without a status.

Days with any logs for the selected habit are marked with a dot, also for weekly habits and not scheduled days.

## Section header

"Habits · " with the name of the selected habit, and the hint "Tap a habit to show its days above."

## Active habits

It is a list with the habits active in the selected week (the habit start/end dates overlap the week). Each item on the list contains:
- Icon of the habit, on the color of the habit (see create_habit.md)
- Habit name, cut to one line if it's too long
- Goal (30 minutes a day, 3 times a week, Once daily on Tue, Thu)
- Week result
    - Check in a full ring: the goal of the week is reached. For daily habits all scheduled days are reached, for weekly habits the sum of logged values reached the target. In the current week it's displayed as soon as the goal is reached
    - Cross: past week, the goal was not reached
    - Progress ring: current or future week, the goal is not reached yet. Contains reached days / scheduled days for daily habits, and logged / target value for weekly habits, e.g. "2/3". If the text is longer than 4 characters, a percentage is displayed instead, e.g. "80%" for 80/100
- 7 dots (Monday to Sunday) with the status of each day: green - reached, amber - partly done, red - missed, outlined - scheduled, dimmed - no status. For weekly habits all dots are dimmed

When a habit reaches its goal, the ring pulses and the phone vibrates lightly.

Always one item is selected and outlined, by default the first one from the list. Tapping an item selects it. The selection is kept when switching weeks. If the selected habit is not active in the selected week, the first one is selected.

# States

- Loading - placeholders in the shape of the list items
- No habits active in the selected week - "No habits this week" with the message "Create a habit on the Habits tab to start tracking.". The week range and the week view stay visible, the summary card and the section header are hidden
- Error - "Could not load habits" or "Could not load logs" with the error details and a "Retry" button

