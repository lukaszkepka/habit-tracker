// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'Zapisz';

  @override
  String get edit => 'Edytuj';

  @override
  String get delete => 'Usuń';

  @override
  String get undo => 'Cofnij';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get loading => 'Wczytywanie';

  @override
  String get comingSoon => 'Już wkrótce';

  @override
  String get habits => 'Nawyki';

  @override
  String get createHabit => 'Utwórz nawyk';

  @override
  String get noHabitsYet => 'Brak nawyków';

  @override
  String get couldNotLoadHabits => 'Nie udało się wczytać nawyków';

  @override
  String get hours => 'Godziny';

  @override
  String get minutes => 'Minuty';

  @override
  String get enterPositiveNumber => 'Wpisz liczbę całkowitą ≥ 1';

  @override
  String get enterAtLeastOneMinute => 'Wpisz co najmniej 1 minutę';

  @override
  String get thisWeek => 'Tydzień';

  @override
  String get record => 'Zapisz';

  @override
  String get history => 'Historia';

  @override
  String get historyComingSoon => 'Historia aktywności pojawi się wkrótce.';

  @override
  String get settings => 'Ustawienia';

  @override
  String get language => 'Język';

  @override
  String get couldNotSaveLanguage =>
      'Nie udało się zapisać języka. Spróbuj ponownie.';

  @override
  String weekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'Poniedziałek',
      '2': 'Wtorek',
      '3': 'Środa',
      '4': 'Czwartek',
      '5': 'Piątek',
      '6': 'Sobota',
      '7': 'Niedziela',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String weekdayShort(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      '1': 'pon',
      '2': 'wt',
      '3': 'śr',
      '4': 'czw',
      '5': 'pt',
      '6': 'sob',
      '7': 'ndz',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get goalDo => 'Rób';

  @override
  String get goalAvoid => 'Unikaj';

  @override
  String goalMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String goalTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      one: 'Raz',
    );
    return '$_temp0';
  }

  @override
  String goalYesNoDaily(String action) {
    return '$action codziennie';
  }

  @override
  String goalYesNoOnDays(String action, String days) {
    return '$action w dni: $days';
  }

  @override
  String goalPerDay(String amount) {
    return '$amount dziennie';
  }

  @override
  String goalOnDays(String amount, String days) {
    return '$amount dziennie w dni: $days';
  }

  @override
  String goalPerWeek(String amount) {
    return '$amount w tygodniu';
  }

  @override
  String get addHabit => 'Dodaj nawyk';

  @override
  String get createFirstHabit =>
      'Utwórz pierwszy nawyk, aby zacząć śledzić postępy.';

  @override
  String get lastRecordNever => 'Ostatni wpis: brak';

  @override
  String lastRecord(String days) {
    String _temp0 = intl.Intl.selectLogic(days, {
      '0': 'Ostatni wpis: dzisiaj',
      '1': 'Ostatni wpis: wczoraj',
      '2': 'Ostatni wpis: dwa dni temu',
      '3': 'Ostatni wpis: trzy dni temu',
      '4': 'Ostatni wpis: cztery dni temu',
      '5': 'Ostatni wpis: pięć dni temu',
      '6': 'Ostatni wpis: sześć dni temu',
      '7': 'Ostatni wpis: siedem dni temu',
      '8': 'Ostatni wpis: osiem dni temu',
      '9': 'Ostatni wpis: dziewięć dni temu',
      '10': 'Ostatni wpis: dziesięć dni temu',
      'other': 'Ostatni wpis: $days dni temu',
    });
    return '$_temp0';
  }

  @override
  String startedOn(String date) {
    return 'Początek: $date';
  }

  @override
  String get showOptions => 'Pokaż opcje';

  @override
  String get hideOptions => 'Ukryj opcje';

  @override
  String get deleteHabit => 'Usuń nawyk';

  @override
  String deleteHabitQuestion(String name) {
    return 'Usunąć nawyk „$name” i wszystkie jego zapisane aktywności? Tej operacji nie można cofnąć.';
  }

  @override
  String habitDeleted(String name) {
    return 'Usunięto nawyk „$name”';
  }

  @override
  String get couldNotDeleteHabit =>
      'Nie udało się usunąć nawyku. Spróbuj ponownie.';

  @override
  String get newHabit => 'Nowy nawyk';

  @override
  String get editHabit => 'Edytuj nawyk';

  @override
  String createHabitQuestion(String name) {
    return 'Zapisać nawyk „$name” i dodać go do aktywnych nawyków?';
  }

  @override
  String get create => 'Utwórz';

  @override
  String habitCreated(String name) {
    return 'Utworzono nawyk „$name”';
  }

  @override
  String habitSaved(String name) {
    return 'Zapisano nawyk „$name”';
  }

  @override
  String get couldNotSaveHabit =>
      'Nie udało się zapisać nawyku. Spróbuj ponownie.';

  @override
  String get remindersBlocked =>
      'Przypomnienia są zablokowane, zezwól na powiadomienia w ustawieniach systemu.';

  @override
  String get name => 'Nazwa';

  @override
  String get enterName => 'Wpisz nazwę';

  @override
  String get description => 'Opis';

  @override
  String get period => 'Okres';

  @override
  String get periodHint =>
      'W tym okresie zapisane aktywności są porównywane z celem.';

  @override
  String get periodDaily => 'Dzień';

  @override
  String get periodWeekly => 'Tydzień';

  @override
  String get days => 'Dni';

  @override
  String get daysHint => 'Wpisy w inne dni nie liczą się do celu.';

  @override
  String get goal => 'Cel';

  @override
  String get goalTypeLocked =>
      'Nie można zmienić rodzaju celu, ponieważ nawyk ma już zapisane aktywności.';

  @override
  String get goalTypeYesNo => 'Tak/Nie';

  @override
  String get goalTypeNumeric => 'Liczba';

  @override
  String get goalTypeTime => 'Czas';

  @override
  String get yesDoIt => 'Tak – robię to';

  @override
  String get noAvoidIt => 'Nie – unikam';

  @override
  String get target => 'Cel';

  @override
  String get unitOptional => 'Jednostka (opcjonalnie)';

  @override
  String get unitExample => 'np. stron';

  @override
  String get invalidTime => 'Nieprawidłowy czas';

  @override
  String get appearance => 'Wygląd';

  @override
  String get color => 'Kolor';

  @override
  String get icon => 'Ikona';

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get remindMe => 'Przypominaj o zapisaniu aktywności';

  @override
  String get notificationTime => 'Godzina';

  @override
  String get sentOnHabitDays => 'Wysyłane w wybrane dni nawyku.';

  @override
  String get dates => 'Daty';

  @override
  String get startDate => 'Data rozpoczęcia';

  @override
  String get endDate => 'Data zakończenia';

  @override
  String get noEndDate => 'Brak';

  @override
  String get clearEndDate => 'Usuń datę zakończenia';

  @override
  String tintName(String tint) {
    String _temp0 = intl.Intl.selectLogic(tint, {
      'teal': 'Morski',
      'amber': 'Bursztynowy',
      'coral': 'Koralowy',
      'violet': 'Fioletowy',
      'blue': 'Niebieski',
      'pink': 'Różowy',
      'green': 'Zielony',
      'brown': 'Brązowy',
      'cyan': 'Błękitny',
      'orange': 'Pomarańczowy',
      'indigo': 'Indygo',
      'lime': 'Limonkowy',
      'magenta': 'Magenta',
      'slate': 'Stalowy',
      'yellow': 'Żółty',
      'crimson': 'Karmazynowy',
      'forest': 'Leśny',
      'navy': 'Granatowy',
      'plum': 'Śliwkowy',
      'olive': 'Oliwkowy',
      'other': '$tint',
    });
    return '$_temp0';
  }

  @override
  String iconName(String icon) {
    String _temp0 = intl.Intl.selectLogic(icon, {
      'check': 'Zadanie',
      'number': 'Liczba',
      'timer': 'Stoper',
      'book': 'Książka',
      'write': 'Pisanie',
      'study': 'Nauka',
      'language': 'Języki',
      'code': 'Kod',
      'music': 'Muzyka',
      'art': 'Sztuka',
      'dumbbell': 'Hantle',
      'run': 'Bieganie',
      'walk': 'Spacer',
      'bike': 'Rower',
      'swim': 'Pływanie',
      'meditation': 'Medytacja',
      'sleep': 'Sen',
      'water': 'Woda',
      'food': 'Jedzenie',
      'coffee': 'Kawa',
      'medication': 'Leki',
      'heart': 'Serce',
      'noSmoking': 'Bez palenia',
      'noPhone': 'Bez telefonu',
      'cleaning': 'Sprzątanie',
      'plant': 'Roślina',
      'pet': 'Zwierzę',
      'people': 'Ludzie',
      'work': 'Praca',
      'money': 'Pieniądze',
      'other': '$icon',
    });
    return '$_temp0';
  }

  @override
  String get recordActivity => 'Zapisz aktywność';

  @override
  String get createHabitToLog =>
      'Utwórz nawyk, aby zapisać pierwszą aktywność.';

  @override
  String get noActiveHabitsOnDate => 'W tym dniu żaden nawyk nie jest aktywny.';

  @override
  String get habit => 'Nawyk';

  @override
  String get chooseHabit => 'Wybierz nawyk';

  @override
  String get date => 'Data';

  @override
  String get today => 'Dzisiaj';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String dateWithYear(String date, String year) {
    return '$date $year';
  }

  @override
  String get noteOptional => 'Notatka (opcjonalnie)';

  @override
  String activityLogged(String name) {
    return 'Zapisano aktywność „$name”';
  }

  @override
  String get couldNotSaveActivity =>
      'Nie udało się zapisać aktywności. Spróbuj ponownie.';

  @override
  String get couldNotUndo => 'Nie udało się cofnąć. Spróbuj ponownie.';

  @override
  String get dayNotScheduled =>
      'Ten dzień nie jest zaplanowany, więc nie będzie liczony do celu.';

  @override
  String alreadyAnswered(String answer) {
    return 'Zapisana odpowiedź: $answer. Zapisanie nowej ją zastąpi.';
  }

  @override
  String minutesAfterOf(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut',
      one: '1 minuty',
    );
    return '$_temp0';
  }

  @override
  String loggedOnDay(int logged, String target) {
    return 'Zapisano $logged z $target w tym dniu';
  }

  @override
  String loggedInWeek(int logged, String target) {
    return 'Zapisano $logged z $target w tym tygodniu';
  }

  @override
  String get answerDone => 'Zrobione';

  @override
  String get answerNotDone => 'Niezrobione';

  @override
  String get answerAvoided => 'Udało się';

  @override
  String get answerSlipped => 'Nie udało się';

  @override
  String get chooseAnswer => 'Wybierz odpowiedź';

  @override
  String get value => 'Wartość';

  @override
  String get enterAtMostOneDay => 'Wpisz najwyżej 24 godziny';

  @override
  String get couldNotLoadLogs => 'Nie udało się wczytać wpisów';

  @override
  String get noHabitsThisWeek => 'Brak nawyków w tym tygodniu';

  @override
  String get createHabitOnHabitsTab =>
      'Utwórz nawyk w zakładce Nawyki, aby zacząć śledzić postępy.';

  @override
  String get ofWeeklyGoals => 'celów tygodnia';

  @override
  String get noneCompleted => 'Brak gotowych nawyków';

  @override
  String get noneCompletedYet => 'Na razie brak gotowych nawyków';

  @override
  String allCompleted(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Gotowe: wszystkie $total nawyku',
      many: 'Gotowe: wszystkie $total nawyków',
      few: 'Gotowe: wszystkie $total nawyki',
      one: 'Gotowe: 1 nawyk',
    );
    return '$_temp0';
  }

  @override
  String someCompleted(int reached, int total) {
    return 'Gotowe: $reached z $total nawyków';
  }

  @override
  String get dayToday => 'dzisiaj';

  @override
  String get dayGoalReached => 'cel osiągnięty';

  @override
  String dayPartOfGoal(int percent) {
    return '$percent% celu';
  }

  @override
  String get dayGoalMissed => 'cel nieosiągnięty';

  @override
  String get dayScheduled => 'zaplanowany';

  @override
  String get dayNotScheduledLabel => 'niezaplanowany';

  @override
  String get dayHasLogs => 'ma wpisy';

  @override
  String weekGoalMissed(int done, int target) {
    return 'Cel nieosiągnięty, $done z $target';
  }

  @override
  String weekGoalReached(int done, int target) {
    return 'Cel osiągnięty, $done z $target';
  }

  @override
  String weekInProgress(int done, int target) {
    return 'W trakcie, $done z $target';
  }

  @override
  String get reminderChannelName => 'Przypomnienia o nawykach';

  @override
  String get reminderChannelDescription =>
      'Przypomnienia o zapisaniu aktywności nawyków';
}
