# Description

Displays all habits created by the user and allows to create a new one. It's opened with "Habits" in the bottom menu.

# Components

## List of habits

Contains every habit, regardless of its start and end date, so also the ones that already ended or have not started yet. New habits are added at the end of the list. 

Each item on the list contains:
- Icon of the goal type (Yes/No, Numeric, Time), on a color assigned automatically to the habit
- Habit name, cut to one line if it's too long
- Goal (30 minutes a day, 3 times a week, Once daily on Tue, Thu)
- Last record - text showing how long ago was the last logged activity e.g. "Last record two days ago"
    - Counted in calendar days: "today", "yesterday", "two days ago"
    - Numbers up to ten are written as words, higher ones as digits, e.g. "11 days ago"
    - "never" if nothing is logged
- Started - the start date of the habit

Example item:

```
Practice guitar

30 minutes a day
Last record 2 days ago
Started 01-12-2026
```

Dates are displayed in the format DD-MM-YYYY, e.g. "Started 01-12-2026".
The list refreshes by itself when a habit is created or an activity is logged.

### Recording an activity

Double tapping an item opens the record activity pop up with this habit already selected (see recording_activity.md). If the habit is not active today (already ended or not started yet), the pop up opens without a selected habit. A single tap does nothing. Taps on the arrow and the option icons don't count as a double tap on the item.

### Additional options

Each item has an arrow in the bottom right corner. Tapping it expands the item and shows a row of icons at the bottom. The arrow then points up, and tapping it again collapses the item. Only one item can be expanded at a time.

Icons:
- Edit - opens the habit form filled with the data of the habit (see create_habit.md)
- Delete - asks for confirmation, informing that all logged activities of the habit are deleted too. This can't be undone.

## Add button

The "+" button floating over the list. Opens the form for creating a habit (see create_habit.md). After the habit is created, the user goes back to the list and a message "“Habit name” created" is displayed.

# States

- Loading - placeholders in the shape of the list items
- No habits - "No habits yet" with a "Create habit" button, which opens the same form as the "+" button
- Error - "Could not load habits" with the error details and a "Retry" button

# Out of scope

- Habit details
- Reordering the list by drag and drop
- Records count and current status of the habit (described in ../project.md)
