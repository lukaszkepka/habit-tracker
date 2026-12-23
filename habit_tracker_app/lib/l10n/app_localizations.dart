import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pl'),
  ];

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @habits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habits;

  /// No description provided for @createHabit.
  ///
  /// In en, this message translates to:
  /// **'Create habit'**
  String get createHabit;

  /// No description provided for @noHabitsYet.
  ///
  /// In en, this message translates to:
  /// **'No habits yet'**
  String get noHabitsYet;

  /// No description provided for @couldNotLoadHabits.
  ///
  /// In en, this message translates to:
  /// **'Could not load habits'**
  String get couldNotLoadHabits;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// No description provided for @enterPositiveNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number ≥ 1'**
  String get enterPositiveNumber;

  /// No description provided for @enterAtLeastOneMinute.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 1 minute'**
  String get enterAtLeastOneMinute;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @record.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get record;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @historyComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Activity history is coming soon.'**
  String get historyComingSoon;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @couldNotSaveLanguage.
  ///
  /// In en, this message translates to:
  /// **'Could not save the language. Try again.'**
  String get couldNotSaveLanguage;

  /// Starts with a capital letter; the first letter is shown above the days of the week view. 1 = Monday.
  ///
  /// In en, this message translates to:
  /// **'{day, select, 1{Monday} 2{Tuesday} 3{Wednesday} 4{Thursday} 5{Friday} 6{Saturday} 7{Sunday} other{}}'**
  String weekdayName(String day);

  /// No description provided for @weekdayShort.
  ///
  /// In en, this message translates to:
  /// **'{day, select, 1{Mon} 2{Tue} 3{Wed} 4{Thu} 5{Fri} 6{Sat} 7{Sun} other{}}'**
  String weekdayShort(String day);

  /// No description provided for @goalDo.
  ///
  /// In en, this message translates to:
  /// **'Do'**
  String get goalDo;

  /// No description provided for @goalAvoid.
  ///
  /// In en, this message translates to:
  /// **'Don\'t do'**
  String get goalAvoid;

  /// No description provided for @goalMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String goalMinutes(int count);

  /// No description provided for @goalTimes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Once} other{{count} times}}'**
  String goalTimes(int count);

  /// action is goalDo or goalAvoid.
  ///
  /// In en, this message translates to:
  /// **'{action} daily'**
  String goalYesNoDaily(String action);

  /// No description provided for @goalYesNoOnDays.
  ///
  /// In en, this message translates to:
  /// **'{action} daily on {days}'**
  String goalYesNoOnDays(String action, String days);

  /// amount is goalMinutes, goalTimes or a number with the unit entered by the user.
  ///
  /// In en, this message translates to:
  /// **'{amount} a day'**
  String goalPerDay(String amount);

  /// No description provided for @goalOnDays.
  ///
  /// In en, this message translates to:
  /// **'{amount} daily on {days}'**
  String goalOnDays(String amount, String days);

  /// No description provided for @goalPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{amount} a week'**
  String goalPerWeek(String amount);

  /// No description provided for @addHabit.
  ///
  /// In en, this message translates to:
  /// **'Add habit'**
  String get addHabit;

  /// No description provided for @createFirstHabit.
  ///
  /// In en, this message translates to:
  /// **'Create your first habit to start tracking.'**
  String get createFirstHabit;

  /// No description provided for @lastRecordNever.
  ///
  /// In en, this message translates to:
  /// **'Last record never'**
  String get lastRecordNever;

  /// No description provided for @lastRecord.
  ///
  /// In en, this message translates to:
  /// **'{days, select, 0{Last record today} 1{Last record yesterday} 2{Last record two days ago} 3{Last record three days ago} 4{Last record four days ago} 5{Last record five days ago} 6{Last record six days ago} 7{Last record seven days ago} 8{Last record eight days ago} 9{Last record nine days ago} 10{Last record ten days ago} other{Last record {days} days ago}}'**
  String lastRecord(String days);

  /// No description provided for @startedOn.
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String startedOn(String date);

  /// No description provided for @showOptions.
  ///
  /// In en, this message translates to:
  /// **'Show options'**
  String get showOptions;

  /// No description provided for @hideOptions.
  ///
  /// In en, this message translates to:
  /// **'Hide options'**
  String get hideOptions;

  /// No description provided for @deleteHabit.
  ///
  /// In en, this message translates to:
  /// **'Delete habit'**
  String get deleteHabit;

  /// No description provided for @deleteHabitQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}” and all its logged activities? This can’t be undone.'**
  String deleteHabitQuestion(String name);

  /// No description provided for @habitDeleted.
  ///
  /// In en, this message translates to:
  /// **'“{name}” deleted'**
  String habitDeleted(String name);

  /// No description provided for @couldNotDeleteHabit.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the habit. Try again.'**
  String get couldNotDeleteHabit;

  /// No description provided for @newHabit.
  ///
  /// In en, this message translates to:
  /// **'New habit'**
  String get newHabit;

  /// No description provided for @editHabit.
  ///
  /// In en, this message translates to:
  /// **'Edit habit'**
  String get editHabit;

  /// No description provided for @createHabitQuestion.
  ///
  /// In en, this message translates to:
  /// **'Save “{name}” and add it to your active habits?'**
  String createHabitQuestion(String name);

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @habitCreated.
  ///
  /// In en, this message translates to:
  /// **'“{name}” created'**
  String habitCreated(String name);

  /// No description provided for @habitSaved.
  ///
  /// In en, this message translates to:
  /// **'“{name}” saved'**
  String habitSaved(String name);

  /// No description provided for @couldNotSaveHabit.
  ///
  /// In en, this message translates to:
  /// **'Could not save the habit. Try again.'**
  String get couldNotSaveHabit;

  /// No description provided for @remindersBlocked.
  ///
  /// In en, this message translates to:
  /// **'Reminders are blocked, allow notifications in the system settings.'**
  String get remindersBlocked;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get enterName;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @period.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period;

  /// No description provided for @periodHint.
  ///
  /// In en, this message translates to:
  /// **'Logged activities are evaluated against the goal in this period.'**
  String get periodHint;

  /// No description provided for @periodDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get periodDaily;

  /// No description provided for @periodWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get periodWeekly;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @daysHint.
  ///
  /// In en, this message translates to:
  /// **'Logs on other days do not count to the goal.'**
  String get daysHint;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goal;

  /// No description provided for @goalTypeLocked.
  ///
  /// In en, this message translates to:
  /// **'The goal type cannot be changed, because the habit already has logged activities.'**
  String get goalTypeLocked;

  /// No description provided for @goalTypeYesNo.
  ///
  /// In en, this message translates to:
  /// **'Yes/No'**
  String get goalTypeYesNo;

  /// No description provided for @goalTypeNumeric.
  ///
  /// In en, this message translates to:
  /// **'Numeric'**
  String get goalTypeNumeric;

  /// No description provided for @goalTypeTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get goalTypeTime;

  /// No description provided for @yesDoIt.
  ///
  /// In en, this message translates to:
  /// **'Yes – do it'**
  String get yesDoIt;

  /// No description provided for @noAvoidIt.
  ///
  /// In en, this message translates to:
  /// **'No – avoid it'**
  String get noAvoidIt;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @unitOptional.
  ///
  /// In en, this message translates to:
  /// **'Unit (optional)'**
  String get unitOptional;

  /// No description provided for @unitExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. pages'**
  String get unitExample;

  /// No description provided for @invalidTime.
  ///
  /// In en, this message translates to:
  /// **'Invalid time'**
  String get invalidTime;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @icon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get icon;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me to log the activity'**
  String get remindMe;

  /// No description provided for @notificationTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get notificationTime;

  /// No description provided for @sentOnHabitDays.
  ///
  /// In en, this message translates to:
  /// **'Sent on the selected habit days.'**
  String get sentOnHabitDays;

  /// No description provided for @dates.
  ///
  /// In en, this message translates to:
  /// **'Dates'**
  String get dates;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get endDate;

  /// No description provided for @noEndDate.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noEndDate;

  /// No description provided for @clearEndDate.
  ///
  /// In en, this message translates to:
  /// **'Clear end date'**
  String get clearEndDate;

  /// Keys are the names of the HabitTint values.
  ///
  /// In en, this message translates to:
  /// **'{tint, select, teal{Teal} amber{Amber} coral{Coral} violet{Violet} blue{Blue} pink{Pink} green{Green} brown{Brown} cyan{Cyan} orange{Orange} indigo{Indigo} lime{Lime} magenta{Magenta} slate{Slate} yellow{Yellow} crimson{Crimson} forest{Forest} navy{Navy} plum{Plum} olive{Olive} other{{tint}}}'**
  String tintName(String tint);

  /// Keys are the names of the HabitIcon values.
  ///
  /// In en, this message translates to:
  /// **'{icon, select, check{Check} number{Number} timer{Timer} book{Book} write{Writing} study{Study} language{Language} code{Code} music{Music} art{Art} dumbbell{Dumbbell} run{Running} walk{Walking} bike{Cycling} swim{Swimming} meditation{Meditation} sleep{Sleep} water{Water} food{Food} coffee{Coffee} medication{Medication} heart{Heart} noSmoking{No smoking} noPhone{No phone} cleaning{Cleaning} plant{Plant} pet{Pet} people{People} work{Work} money{Money} other{{icon}}}'**
  String iconName(String icon);

  /// No description provided for @recordActivity.
  ///
  /// In en, this message translates to:
  /// **'Record activity'**
  String get recordActivity;

  /// No description provided for @createHabitToLog.
  ///
  /// In en, this message translates to:
  /// **'Create a habit to log your first activity.'**
  String get createHabitToLog;

  /// No description provided for @noActiveHabitsOnDate.
  ///
  /// In en, this message translates to:
  /// **'No habits are active on this date.'**
  String get noActiveHabitsOnDate;

  /// No description provided for @habit.
  ///
  /// In en, this message translates to:
  /// **'Habit'**
  String get habit;

  /// No description provided for @chooseHabit.
  ///
  /// In en, this message translates to:
  /// **'Choose a habit'**
  String get chooseHabit;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// date is e.g. Thu, Dec 3.
  ///
  /// In en, this message translates to:
  /// **'{date}, {year}'**
  String dateWithYear(String date, String year);

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @activityLogged.
  ///
  /// In en, this message translates to:
  /// **'“{name}” logged'**
  String activityLogged(String name);

  /// No description provided for @couldNotSaveActivity.
  ///
  /// In en, this message translates to:
  /// **'Could not save the activity. Try again.'**
  String get couldNotSaveActivity;

  /// No description provided for @couldNotUndo.
  ///
  /// In en, this message translates to:
  /// **'Could not undo. Try again.'**
  String get couldNotUndo;

  /// No description provided for @dayNotScheduled.
  ///
  /// In en, this message translates to:
  /// **'This day is not scheduled, so it will not count to the goal.'**
  String get dayNotScheduled;

  /// No description provided for @alreadyAnswered.
  ///
  /// In en, this message translates to:
  /// **'Already answered: {answer}. Saving replaces this answer.'**
  String alreadyAnswered(String answer);

  /// The target in loggedOnDay and loggedInWeek.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String minutesAfterOf(int count);

  /// No description provided for @loggedOnDay.
  ///
  /// In en, this message translates to:
  /// **'{logged} of {target} logged on this day'**
  String loggedOnDay(int logged, String target);

  /// No description provided for @loggedInWeek.
  ///
  /// In en, this message translates to:
  /// **'{logged} of {target} logged in this week'**
  String loggedInWeek(int logged, String target);

  /// No description provided for @answerDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get answerDone;

  /// No description provided for @answerNotDone.
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get answerNotDone;

  /// No description provided for @answerAvoided.
  ///
  /// In en, this message translates to:
  /// **'Avoided it'**
  String get answerAvoided;

  /// No description provided for @answerSlipped.
  ///
  /// In en, this message translates to:
  /// **'Slipped'**
  String get answerSlipped;

  /// No description provided for @chooseAnswer.
  ///
  /// In en, this message translates to:
  /// **'Choose an answer'**
  String get chooseAnswer;

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get value;

  /// No description provided for @enterAtMostOneDay.
  ///
  /// In en, this message translates to:
  /// **'Enter at most 24 hours'**
  String get enterAtMostOneDay;

  /// No description provided for @couldNotLoadLogs.
  ///
  /// In en, this message translates to:
  /// **'Could not load logs'**
  String get couldNotLoadLogs;

  /// No description provided for @noHabitsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'No habits this week'**
  String get noHabitsThisWeek;

  /// No description provided for @createHabitOnHabitsTab.
  ///
  /// In en, this message translates to:
  /// **'Create a habit on the Habits tab to start tracking.'**
  String get createHabitOnHabitsTab;

  /// No description provided for @ofWeeklyGoals.
  ///
  /// In en, this message translates to:
  /// **'of your weekly goals'**
  String get ofWeeklyGoals;

  /// No description provided for @noneCompleted.
  ///
  /// In en, this message translates to:
  /// **'No habits completed'**
  String get noneCompleted;

  /// No description provided for @noneCompletedYet.
  ///
  /// In en, this message translates to:
  /// **'No habits completed yet'**
  String get noneCompletedYet;

  /// No description provided for @allCompleted.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =1{1 habit completed} other{All {total} habits completed}}'**
  String allCompleted(int total);

  /// total is at least 2.
  ///
  /// In en, this message translates to:
  /// **'{reached} of {total} habits completed'**
  String someCompleted(int reached, int total);

  /// No description provided for @dayToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get dayToday;

  /// No description provided for @dayGoalReached.
  ///
  /// In en, this message translates to:
  /// **'goal reached'**
  String get dayGoalReached;

  /// No description provided for @dayPartOfGoal.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of goal'**
  String dayPartOfGoal(int percent);

  /// No description provided for @dayGoalMissed.
  ///
  /// In en, this message translates to:
  /// **'goal missed'**
  String get dayGoalMissed;

  /// No description provided for @dayScheduled.
  ///
  /// In en, this message translates to:
  /// **'scheduled'**
  String get dayScheduled;

  /// No description provided for @dayNotScheduledLabel.
  ///
  /// In en, this message translates to:
  /// **'not scheduled'**
  String get dayNotScheduledLabel;

  /// No description provided for @dayHasLogs.
  ///
  /// In en, this message translates to:
  /// **'has logs'**
  String get dayHasLogs;

  /// No description provided for @weekGoalMissed.
  ///
  /// In en, this message translates to:
  /// **'Goal missed, {done} of {target}'**
  String weekGoalMissed(int done, int target);

  /// No description provided for @weekGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached, {done} of {target}'**
  String weekGoalReached(int done, int target);

  /// No description provided for @weekInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress, {done} of {target}'**
  String weekInProgress(int done, int target);

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Habit reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to log the activity of your habits'**
  String get reminderChannelDescription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
