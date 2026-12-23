import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../core/domain/habit_definition.dart';
import '../core/domain/habit_log.dart';
import '../core/domain/habit_progress.dart';
import '../core/domain/habits_repository.dart';
import '../core/logger.dart';
import '../l10n/l10n.dart';
import '../settings/settings_controller.dart';
import 'reminder_plan.dart';

/// Does nothing until [ReminderService.start] is called.
final reminderService = ReminderService._();

/// Android delivers inexact alarms late; one that is due but not displayed yet
/// must not be cancelled when the app is opened in the meantime.
const _deliveryWindow = Duration(hours: 1);

const _channelId = 'habit_reminders';
const _channelImportance = Importance.high;

NotificationDetails _notificationDetails(AppLocalizations l10n) =>
    NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        l10n.reminderChannelName,
        channelDescription: l10n.reminderChannelDescription,
        importance: _channelImportance,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
      ),
      iOS: const DarwinNotificationDetails(),
    );

/// Keeps the notifications planned in the system in line with the habits and
/// their logs.
class ReminderService {
  ReminderService._();

  final _plugin = FlutterLocalNotificationsPlugin();

  /// Habit whose notification was tapped. Set back to null once handled.
  final tappedHabitId = ValueNotifier<int?>(null);

  /// Null when not started or not supported on this platform.
  HabitsRepository? _repository;

  /// Set together with [_repository].
  late SettingsController _settings;

  StreamSubscription<List<HabitDefinition>>? _habitsSubscription;
  StreamSubscription<List<HabitLog>>? _logsSubscription;
  List<HabitDefinition>? _habits;
  List<HabitLog>? _logs;

  bool _syncing = false;
  bool _syncAgain = false;

  /// Plans the reminders now and each time the app is opened, the habits or
  /// logs in [repository] change, or the language in [settings] changes.
  Future<void> start(
    HabitsRepository repository,
    SettingsController settings,
  ) async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return;
    }
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_notification'),
          // The permission is requested when a habit with a reminder is saved.
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
        onDidReceiveNotificationResponse: _onTapped,
      );
      final launch = await _plugin.getNotificationAppLaunchDetails();
      final response = launch?.notificationResponse;
      if (launch != null &&
          launch.didNotificationLaunchApp &&
          response != null) {
        _onTapped(response);
      }
    } catch (e, stackTrace) {
      mainLogger.severe('Could not start the reminders: $e', e, stackTrace);
      return;
    }
    _repository = repository;
    _settings = settings;
    settings.addListener(_sync);
    // Never disposed, the service lives as long as the app.
    AppLifecycleListener(onResume: _watch);
    _watch();
  }

  /// Asks for the permission to send notifications, unless already decided.
  /// Returns false if they are blocked.
  Future<bool> requestPermission() async {
    if (_repository == null) return true;
    try {
      final granted = defaultTargetPlatform == TargetPlatform.android
          ? await _plugin
                .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin
                >()
                ?.requestNotificationsPermission()
          : await _plugin
                .resolvePlatformSpecificImplementation<
                  IOSFlutterLocalNotificationsPlugin
                >()
                ?.requestPermissions(alert: true, sound: true);
      // iOS rejects notifications planned before the permission is granted.
      if (granted ?? false) unawaited(_sync());
      return granted ?? false;
    } catch (e, stackTrace) {
      mainLogger.severe(
        'Could not request the notification permission: $e',
        e,
        stackTrace,
      );
      return false;
    }
  }

  void _onTapped(NotificationResponse response) {
    tappedHabitId.value = int.tryParse(response.payload ?? '');
  }

  /// Restarted on every resume, as the current week may have changed.
  void _watch() {
    final repository = _repository;
    if (repository == null) return;
    _habitsSubscription?.cancel();
    _logsSubscription?.cancel();
    _habits = null;
    _logs = null;

    void onError(Object e, StackTrace stackTrace) => mainLogger.severe(
      'Could not load the habits for reminders: $e',
      e,
      stackTrace,
    );

    _habitsSubscription = repository.watchHabits().listen((habits) {
      _habits = habits;
      _sync();
    }, onError: onError);
    final weekStart = weekStartOf(DateTime.now());
    _logsSubscription = repository
        .watchLogsBetween(weekStart, addDays(weekStart, 7))
        .listen((logs) {
          _logs = logs;
          _sync();
        }, onError: onError);
  }

  /// Runs one at a time; changes made meanwhile are applied by another run.
  Future<void> _sync() async {
    _syncAgain = true;
    if (_syncing) return;
    _syncing = true;
    try {
      while (_syncAgain) {
        _syncAgain = false;
        final habits = _habits;
        final logs = _logs;
        if (habits == null || logs == null) break;
        await _plan(habits, logs);
      }
    } catch (e, stackTrace) {
      mainLogger.severe('Could not plan the reminders: $e', e, stackTrace);
    } finally {
      _syncing = false;
    }
  }

  Future<void> _plan(List<HabitDefinition> habits, List<HabitLog> logs) async {
    final l10n = _settings.l10n;
    // Also renames a channel that was created in another language.
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          AndroidNotificationChannel(
            _channelId,
            l10n.reminderChannelName,
            description: l10n.reminderChannelDescription,
            importance: _channelImportance,
          ),
        );

    final now = DateTime.now();
    final reminders = planReminders(
      habits: habits,
      logs: logs,
      from: now.subtract(_deliveryWindow),
    );

    final plannedIds = {for (final r in reminders) r.id};
    for (final pending in await _plugin.pendingNotificationRequests()) {
      if (!plannedIds.contains(pending.id)) {
        await _plugin.cancel(id: pending.id);
      }
    }

    for (final reminder in reminders) {
      // The plugin rejects dates in the past, also when they pass meanwhile.
      if (!reminder.at.isAfter(
        DateTime.now().add(const Duration(seconds: 1)),
      )) {
        continue;
      }
      await _plugin.zonedSchedule(
        id: reminder.id,
        title: reminder.habit.name,
        body: l10n.goalDescription(reminder.habit),
        payload: '${reminder.habit.id}',
        // A fixed moment, so the time zone does not matter.
        scheduledDate: tz.TZDateTime.from(reminder.at, tz.UTC),
        notificationDetails: _notificationDetails(l10n),
        // Exact alarms need a special permission.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}
