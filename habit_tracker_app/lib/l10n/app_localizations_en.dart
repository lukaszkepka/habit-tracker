// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get undo => 'Undo';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get habits => 'Habits';

  @override
  String get createHabit => 'Create habit';

  @override
  String get noHabitsYet => 'No habits yet';

  @override
  String get couldNotLoadHabits => 'Could not load habits';

  @override
  String get hours => 'Hours';

  @override
  String get minutes => 'Minutes';

  @override
  String get enterPositiveNumber => 'Enter a whole number ≥ 1';

  @override
  String get enterAtLeastOneMinute => 'Enter at least 1 minute';

  @override
  String get thisWeek => 'This week';

  @override
  String get record => 'Record';

  @override
  String get history => 'History';

  @override
  String get historyComingSoon => 'Activity history is coming soon.';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get couldNotSaveLanguage => 'Could not save the language. Try again.';

  @override
  String weekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'Monday',
      '2': 'Tuesday',
      '3': 'Wednesday',
      '4': 'Thursday',
      '5': 'Friday',
      '6': 'Saturday',
      '7': 'Sunday',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String weekdayShort(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'Mon',
      '2': 'Tue',
      '3': 'Wed',
      '4': 'Thu',
      '5': 'Fri',
      '6': 'Sat',
      '7': 'Sun',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get goalDo => 'Do';

  @override
  String get goalAvoid => 'Don\'t do';

  @override
  String goalMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String goalTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: 'Once',
    );
    return '$_temp0';
  }

  @override
  String goalYesNoDaily(String action) {
    return '$action daily';
  }

  @override
  String goalYesNoOnDays(String action, String days) {
    return '$action daily on $days';
  }

  @override
  String goalPerDay(String amount) {
    return '$amount a day';
  }

  @override
  String goalOnDays(String amount, String days) {
    return '$amount daily on $days';
  }

  @override
  String goalPerWeek(String amount) {
    return '$amount a week';
  }

  @override
  String get addHabit => 'Add habit';

  @override
  String get createFirstHabit => 'Create your first habit to start tracking.';

  @override
  String get lastRecordNever => 'Last record never';

  @override
  String lastRecord(String days) {
    String _temp0 = intl.Intl.selectLogic(days, {
      '0': 'Last record today',
      '1': 'Last record yesterday',
      '2': 'Last record two days ago',
      '3': 'Last record three days ago',
      '4': 'Last record four days ago',
      '5': 'Last record five days ago',
      '6': 'Last record six days ago',
      '7': 'Last record seven days ago',
      '8': 'Last record eight days ago',
      '9': 'Last record nine days ago',
      '10': 'Last record ten days ago',
      'other': 'Last record $days days ago',
    });
    return '$_temp0';
  }

  @override
  String startedOn(String date) {
    return 'Started $date';
  }

  @override
  String get showOptions => 'Show options';

  @override
  String get hideOptions => 'Hide options';

  @override
  String get deleteHabit => 'Delete habit';

  @override
  String deleteHabitQuestion(String name) {
    return 'Delete “$name” and all its logged activities? This can’t be undone.';
  }

  @override
  String habitDeleted(String name) {
    return '“$name” deleted';
  }

  @override
  String get couldNotDeleteHabit => 'Could not delete the habit. Try again.';

  @override
  String get newHabit => 'New habit';

  @override
  String get editHabit => 'Edit habit';

  @override
  String createHabitQuestion(String name) {
    return 'Save “$name” and add it to your active habits?';
  }

  @override
  String get create => 'Create';

  @override
  String habitCreated(String name) {
    return '“$name” created';
  }

  @override
  String habitSaved(String name) {
    return '“$name” saved';
  }

  @override
  String get couldNotSaveHabit => 'Could not save the habit. Try again.';

  @override
  String get remindersBlocked =>
      'Reminders are blocked, allow notifications in the system settings.';

  @override
  String get name => 'Name';

  @override
  String get enterName => 'Enter a name';

  @override
  String get description => 'Description';

  @override
  String get period => 'Period';

  @override
  String get periodHint =>
      'Logged activities are evaluated against the goal in this period.';

  @override
  String get periodDaily => 'Daily';

  @override
  String get periodWeekly => 'Weekly';

  @override
  String get days => 'Days';

  @override
  String get daysHint => 'Logs on other days do not count to the goal.';

  @override
  String get goal => 'Goal';

  @override
  String get goalTypeLocked =>
      'The goal type cannot be changed, because the habit already has logged activities.';

  @override
  String get goalTypeYesNo => 'Yes/No';

  @override
  String get goalTypeNumeric => 'Numeric';

  @override
  String get goalTypeTime => 'Time';

  @override
  String get yesDoIt => 'Yes – do it';

  @override
  String get noAvoidIt => 'No – avoid it';

  @override
  String get target => 'Target';

  @override
  String get unitOptional => 'Unit (optional)';

  @override
  String get unitExample => 'e.g. pages';

  @override
  String get invalidTime => 'Invalid time';

  @override
  String get appearance => 'Appearance';

  @override
  String get color => 'Color';

  @override
  String get icon => 'Icon';

  @override
  String get notifications => 'Notifications';

  @override
  String get remindMe => 'Remind me to log the activity';

  @override
  String get notificationTime => 'Time';

  @override
  String get sentOnHabitDays => 'Sent on the selected habit days.';

  @override
  String get dates => 'Dates';

  @override
  String get startDate => 'Start date';

  @override
  String get endDate => 'End date';

  @override
  String get noEndDate => 'None';

  @override
  String get clearEndDate => 'Clear end date';

  @override
  String tintName(String tint) {
    String _temp0 = intl.Intl.selectLogic(tint, {
      'teal': 'Teal',
      'amber': 'Amber',
      'coral': 'Coral',
      'violet': 'Violet',
      'blue': 'Blue',
      'pink': 'Pink',
      'green': 'Green',
      'brown': 'Brown',
      'cyan': 'Cyan',
      'orange': 'Orange',
      'indigo': 'Indigo',
      'lime': 'Lime',
      'magenta': 'Magenta',
      'slate': 'Slate',
      'yellow': 'Yellow',
      'crimson': 'Crimson',
      'forest': 'Forest',
      'navy': 'Navy',
      'plum': 'Plum',
      'olive': 'Olive',
      'other': '$tint',
    });
    return '$_temp0';
  }

  @override
  String iconName(String icon) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'check': 'Check',
      'number': 'Number',
      'timer': 'Timer',
      'book': 'Book',
      'write': 'Writing',
      'study': 'Study',
      'language': 'Language',
      'code': 'Code',
      'music': 'Music',
      'art': 'Art',
      'dumbbell': 'Dumbbell',
      'run': 'Running',
      'walk': 'Walking',
      'bike': 'Cycling',
      'swim': 'Swimming',
      'meditation': 'Meditation',
      'sleep': 'Sleep',
      'water': 'Water',
      'food': 'Food',
      'coffee': 'Coffee',
      'medication': 'Medication',
      'heart': 'Heart',
      'noSmoking': 'No smoking',
      'noPhone': 'No phone',
      'cleaning': 'Cleaning',
      'plant': 'Plant',
      'pet': 'Pet',
      'people': 'People',
      'work': 'Work',
      'money': 'Money',
      'other': '$icon',
    });
    return '$_temp0';
  }

  @override
  String get recordActivity => 'Record activity';

  @override
  String get createHabitToLog => 'Create a habit to log your first activity.';

  @override
  String get noActiveHabitsOnDate => 'No habits are active on this date.';

  @override
  String get habit => 'Habit';

  @override
  String get chooseHabit => 'Choose a habit';

  @override
  String get date => 'Date';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String dateWithYear(String date, String year) {
    return '$date, $year';
  }

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String activityLogged(String name) {
    return '“$name” logged';
  }

  @override
  String get couldNotSaveActivity => 'Could not save the activity. Try again.';

  @override
  String get couldNotUndo => 'Could not undo. Try again.';

  @override
  String get dayNotScheduled =>
      'This day is not scheduled, so it will not count to the goal.';

  @override
  String alreadyAnswered(String answer) {
    return 'Already answered: $answer. Saving replaces this answer.';
  }

  @override
  String minutesAfterOf(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String loggedOnDay(int logged, String target) {
    return '$logged of $target logged on this day';
  }

  @override
  String loggedInWeek(int logged, String target) {
    return '$logged of $target logged in this week';
  }

  @override
  String get answerDone => 'Done';

  @override
  String get answerNotDone => 'Not done';

  @override
  String get answerAvoided => 'Avoided it';

  @override
  String get answerSlipped => 'Slipped';

  @override
  String get chooseAnswer => 'Choose an answer';

  @override
  String get value => 'Value';

  @override
  String get enterAtMostOneDay => 'Enter at most 24 hours';

  @override
  String get couldNotLoadLogs => 'Could not load logs';

  @override
  String get noHabitsThisWeek => 'No habits this week';

  @override
  String get createHabitOnHabitsTab =>
      'Create a habit on the Habits tab to start tracking.';

  @override
  String get ofWeeklyGoals => 'of your weekly goals';

  @override
  String get noneCompleted => 'No habits completed';

  @override
  String get noneCompletedYet => 'No habits completed yet';

  @override
  String allCompleted(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'All $total habits completed',
      one: '1 habit completed',
    );
    return '$_temp0';
  }

  @override
  String someCompleted(int reached, int total) {
    return '$reached of $total habits completed';
  }

  @override
  String get dayToday => 'today';

  @override
  String get dayGoalReached => 'goal reached';

  @override
  String dayPartOfGoal(int percent) {
    return '$percent% of goal';
  }

  @override
  String get dayGoalMissed => 'goal missed';

  @override
  String get dayScheduled => 'scheduled';

  @override
  String get dayNotScheduledLabel => 'not scheduled';

  @override
  String get dayHasLogs => 'has logs';

  @override
  String weekGoalMissed(int done, int target) {
    return 'Goal missed, $done of $target';
  }

  @override
  String weekGoalReached(int done, int target) {
    return 'Goal reached, $done of $target';
  }

  @override
  String weekInProgress(int done, int target) {
    return 'In progress, $done of $target';
  }

  @override
  String get reminderChannelName => 'Habit reminders';

  @override
  String get reminderChannelDescription =>
      'Reminders to log the activity of your habits';
}
