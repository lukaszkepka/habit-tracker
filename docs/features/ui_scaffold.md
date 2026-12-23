# UI scaffold

This file describes the UI scaffolding - the template for the durable icons, menus that are displayed on the top of the other components.

## The top menu

It's placed on the top on the screen vertically - a standard approach used in the mobile apps. 
Contains:

### Current screen name
Placement: left 
Content: Name of the current screen, for example for active_habit it should display "Habits"
Exception: this_week displays the selected week range, e.g. "21 – 27 December 2026", with the month in the language of the app (see features/this_week.md). A long range is displayed in a smaller font to fit

### Settings
Placement: right 
Content: Just the icon for settings
On click: opens the settings screen (see features/settings.md)

## The bottom menu

It's placed on the bottom on the screen vertically - a standard approach used in the mobile apps. 
It contains the icons that navigate to different screens

### This week 

Icon: calendar_view_week
Navigates to: this_week screen (the default screen on app start)

### Habits 

Icon: checklist
Descriptions: Opens the list of all habits, also the ended and not yet started ones
Navigates to: active_habits screen (see features/habits_list.md)

### Record 

Icon: add_task
Descriptions: Opens a pop up to log a new activity for a habit
Navigates to: nothing, the record pop up opens over the current screen (see features/recording_activity.md)

### History

Icon: history
Descriptions: Opens a history of activity logs
Navigates to: display habit logs screen (not implemented yet)

