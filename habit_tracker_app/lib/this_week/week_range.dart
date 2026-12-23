import 'package:intl/intl.dart';

import '../core/domain/habit_progress.dart';

/// First and last day of the week starting [start], e.g.
/// "21 – 27 December 2026", with the month names in the language of [locale].
String formatWeekRange(DateTime start, String locale) {
  final end = addDays(start, 6);
  final startPattern = start.year != end.year
      ? 'd MMMM y'
      : start.month != end.month
      ? 'd MMMM'
      : 'd';
  return '${DateFormat(startPattern, locale).format(start)} – '
      '${DateFormat('d MMMM y', locale).format(end)}';
}
