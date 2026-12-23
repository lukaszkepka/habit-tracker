# Description

Create a new habit that will be tracked by the application. 

# Habit data

## Habit period
Specifies the period in which all logged activities are evaluated against the goal
- Daily - for habits like: drink cup of water 8 times per day
- Weekly - for habits like: go to gym 3 times per week

In the 'daily' period user can specify the particular days. If the activities are logged in a different days than the specified, it doesn't count to the goal. By default all days are selected and at least one must stay selected.

Examples:
Habit: Go to gym 1 time daily (Tuesday and Thursday)
User needs to log the activity on Tuesday and Thursday. Other days does not count to the goal

Habit: Go to gym 2 times per week
Logged values in the week are summed, so logging the activity twice on the same day also makes the week successfull.

## Goal

User needs to specify when the habit period is classified as successful. We have 3 types of goals:

### Yes/No
User specifies if the habit is succesfull if he does specified thing or does not. Applies only to the daily period. If the activity is not logged, the day is always a failure (also for "No" habits).
Examples:
- Do not use social media (No)
- Describe your day in a dairy (Yes) 

### Numeric
Habits where user needs to do something X times. Optionally he can specify the unit of the value
Examples:
- Stretch 2 times a day (Daily / No unit)
- Read 100 pages a week (Weekly / Unit=Pages)

### Time
Habits where user needs to something for a specified period of time.
Examples:
- Mediate 30 minutes a day

## Appearance

### Color
User picks one of 20 colors. Colors used by other habits can still be picked.

For a new habit, the first color not used by any other habit is preselected. Habits that already ended or have not started yet also count as using their color. If all colors are used, the one used by the fewest habits is preselected.

### Icon
User picks one icon from a fixed set (e.g. book, dumbbell, music, water, sleep). The set also contains the goal type icons.

For a new habit, the icon of the selected goal type is preselected and follows the goal type until the user picks an icon.

## Notifications

User specifies when to get notification with reminder to log the activity. In most cases user selects just an hour. If the habit is "daily", notifications are sent on the selected days. If the habit is "weekly", he can select the days where he will get the notifications (all days by default).

## Other
- Name
- Description
- Start date 
- End date

# Editing a habit

Uses the same form as creating, with the title "Edit habit" and the current data filled in. "Save" saves the changes without an additional confirmation. Going back discards them.

- If the habit has any logged activities, the goal type can't be changed, because the logged values would lose their meaning (e.g. 30 minutes would become 30 times). For the same reason a Yes/No habit with logged activities can't be changed to weekly, as Yes/No applies only to the daily period.
- The color and icon can always be changed. The preselection rules don't apply, the form shows the current color and icon of the habit.
- The other changes also apply to the past, so previous weeks are evaluated against the new goal, period and days.
