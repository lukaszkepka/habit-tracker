# Description

Displays the current week and the active habits.

# Components

## Week view

Contains 7 tiles (Monday to Sunday) with day of week and day of the month. It's quite similar to a standard calendar view, but restricted just to the week. The current day is always highlighted. Each day also can be filled with different colors depending on the selected habit:
- Green: If the goal was reached for the given day. It applies only to daily habits (all days or specified days)
- Red: If the goal was not reached for the given day. It applies only to daily habits and only for the days in the past. 
- Blue: Scheduled days of a daily habit that are today or in the future and the goal is not reached yet.

Days with any logs for the selected habit are marked with a dot.

User can switch the selected week by swiping left or right, without a limit (also to the future weeks).

## Active habits

It is a list with the habits active in the selected week (the habit start/end dates overlap the week). If there are none, the list is empty. Each item on the list contains:
- Habit name
- Goal (30 minutes a day, 3 times a week, once daily on Tue, Thu)
- Icon
    - For the past weeks: Success if the goal was reached in given week (for daily habits: all scheduled days reached), Failure if it was not
    - For the current and future weeks: Progress icon with logged / target value, e.g. 80/100 with the 80 in green. For daily habits it's reached days / scheduled days.

Always one item is selected, by default the first one from the list. If the selected habit is not active in the selected week, the first one is selected.


