# Description

Recording an activity is a pop up (dialog in the middle of the screen) with a form that allows to input all necessary data for logging an activity on a habit.

# Opening the form

- Tapping "Record" in the bottom menu opens the pop up over the current screen, without switching the tab.
- Double tapping a habit on the Habits or This week screen opens the pop up with this habit already selected.
- Tapping a notification opens the app and the pop up with its habit already selected.

# Fields

## Habit
Required. Lists the habits active on the chosen date (between the habit start and end date). Nothing is selected by default, so the activity is not logged on a wrong habit by accident.

## Date
Today by default. Past days are allowed, back to the start date of the habit. Future days are not allowed.

Logs for today are saved with the current time, logs for the past days with 12:00.

## Value
Depends on the goal type of the habit:
- Yes/No - two buttons, none selected by default. "Yes" habits: Done / Not done. "No" habits: Avoided it / Slipped
- Numeric - a whole number, at least 1 (default). Shows the unit of the habit
- Time - hours and minutes, at least 1 minute and at most 24 hours in total. Minutes can be greater than 59, e.g. 90

## Note
Optional text.

## Progress
When the habit is selected, the form shows what is already logged in the period (the chosen day for daily habits, its week for weekly habits), e.g. "20 of 30 minutes logged on this day".

# Rules

- Numeric and Time: many logs per day are allowed, the values are summed.
- Yes/No: one answer per day. A new answer replaces the previous one, and the form says so when the day is already answered.
- Logging on a day that is not scheduled for a daily habit is allowed, but the form informs that it does not count to the goal.

# Saving

- "Cancel" closes the pop up without saving.
- Validation errors are displayed under the fields after pressing "Save".
- After saving, the pop up closes and a message with "Undo" is displayed. Undo removes the log and restores the replaced Yes/No answer.
- If saving fails, the pop up stays open with the entered data and displays an error.
- If there are no habits, the pop up displays a button to create one. If no habits are active on the chosen date, it informs about it.

# Out of scope

- Editing and deleting older logs (belongs to the history)
- Timer for Time habits
- Decimal values
