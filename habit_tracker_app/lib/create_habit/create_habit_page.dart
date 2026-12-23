import 'package:flutter/material.dart';

import '../core/domain/habit_appearance.dart';
import '../core/domain/habit_definition.dart';
import '../core/domain/habit_progress.dart';
import '../ui/components/habit_appearance_pickers.dart';
import '../ui/components/section_header.dart';
import '../ui/theme/app_icons.dart';
import '../ui/theme/app_tokens.dart';

String _formatCalendarDate(DateTime d) {
  final y = d.year.toString().padLeft(4, '0');
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '$y-$m-$day';
}

String _formatNotificationTime(TimeOfDay t) {
  final h = t.hour.toString().padLeft(2, '0');
  final m = t.minute.toString().padLeft(2, '0');
  return '$h:$m';
}

const _weekdayNames = {
  1: 'Monday',
  2: 'Tuesday',
  3: 'Wednesday',
  4: 'Thursday',
  5: 'Friday',
  6: 'Saturday',
  7: 'Sunday',
};

String? _validatePositiveInt(String? value) {
  final n = int.tryParse(value?.trim() ?? '');
  if (n == null || n < 1) {
    return 'Enter a whole number ≥ 1';
  }
  return null;
}

/// Create-habit form aligned with [docs/features/create_habit.md]: period,
/// goal, days, color, icon, notifications, start/end date. Pops with a
/// [NewHabitDefinition] when creation is confirmed.
///
/// With [habit] set, edits that habit instead: the form starts with its data
/// and pops with the changed data.
class CreateHabitPage extends StatefulWidget {
  const CreateHabitPage({super.key, required this.initialTint, this.habit});

  final HabitDefinition? habit;

  /// Color selected when the form opens.
  final HabitTint initialTint;

  @override
  State<CreateHabitPage> createState() => _CreateHabitPageState();
}

class _CreateHabitPageState extends State<CreateHabitPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _targetController = TextEditingController(text: '1');
  final _unitController = TextEditingController();
  final _hoursController = TextEditingController(text: '0');
  final _minutesController = TextEditingController(text: '30');

  HabitPeriod _period = HabitPeriod.daily;
  GoalType _goalType = GoalType.yesNo;
  bool _yesNoDo = true;
  late HabitTint _tint = widget.initialTint;

  /// Null until picked; the icon then follows the goal type.
  HabitIcon? _pickedIcon;
  HabitIcon get _icon => _pickedIcon ?? HabitIcon.forGoalType(_goalType);

  Set<int> _activeDays = {...allWeekdays};
  Set<int> _notificationDays = {...allWeekdays};

  bool _notificationsEnabled = true;
  TimeOfDay _notificationTime = const TimeOfDay(hour: 9, minute: 0);

  late DateTime _startDate;
  DateTime? _endDate;

  /// Logged values only make sense for the goal type they were logged with.
  bool get _goalTypeLocked => widget.habit?.lastRecordedAt != null;

  @override
  void initState() {
    super.initState();
    final habit = widget.habit;
    _startDate = dateOnly(habit?.startDate ?? DateTime.now());
    if (habit != null) _fillFrom(habit);
  }

  void _fillFrom(HabitDefinition habit) {
    _nameController.text = habit.name;
    _descriptionController.text = habit.description;
    _period = habit.period;
    _goalType = habit.goalType;
    _yesNoDo = habit.yesNoDo;
    _pickedIcon = habit.icon;
    _activeDays = {...habit.activeDays};
    _notificationDays = {...habit.notificationDays};
    _endDate = habit.endDate;

    switch (habit.goalType) {
      case GoalType.yesNo:
        break;
      case GoalType.numeric:
        _targetController.text = '${habit.goalTarget}';
        _unitController.text = habit.goalUnit ?? '';
      case GoalType.time:
        _hoursController.text = '${habit.goalTarget ~/ 60}';
        _minutesController.text = '${habit.goalTarget % 60}';
    }

    final notification = habit.notificationTimeMinutes;
    _notificationsEnabled = notification != null;
    if (notification != null) {
      _notificationTime = TimeOfDay(
        hour: notification ~/ 60,
        minute: notification % 60,
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _targetController.dispose();
    _unitController.dispose();
    _hoursController.dispose();
    _minutesController.dispose();
    super.dispose();
  }

  void _setPeriod(HabitPeriod period) {
    setState(() {
      _period = period;
      // Yes/No applies only to the daily period.
      if (period == HabitPeriod.weekly && _goalType == GoalType.yesNo) {
        _goalType = GoalType.numeric;
      }
    });
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365 * 20)),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        if (_endDate != null && _endDate!.isBefore(picked)) {
          _endDate = null;
        }
      });
    }
  }

  Future<void> _pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? _startDate.add(const Duration(days: 30)),
      firstDate: _startDate,
      lastDate: _startDate.add(const Duration(days: 365 * 20)),
    );
    if (picked != null) {
      setState(() => _endDate = picked);
    }
  }

  Future<void> _pickNotificationTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _notificationTime,
    );
    if (picked != null) {
      setState(() => _notificationTime = picked);
    }
  }

  int _goalTarget() {
    switch (_goalType) {
      case GoalType.yesNo:
        return 1;
      case GoalType.numeric:
        return int.parse(_targetController.text.trim());
      case GoalType.time:
        final hours = int.tryParse(_hoursController.text.trim()) ?? 0;
        final minutes = int.tryParse(_minutesController.text.trim()) ?? 0;
        return hours * 60 + minutes;
    }
  }

  NewHabitDefinition _buildResult() {
    final unit = _unitController.text.trim();
    final isDaily = _period == HabitPeriod.daily;
    return NewHabitDefinition(
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      period: _period,
      goalType: _goalType,
      goalTarget: _goalTarget(),
      tint: _tint,
      icon: _icon,
      goalUnit: _goalType == GoalType.numeric && unit.isNotEmpty ? unit : null,
      yesNoDo: _yesNoDo,
      activeDays: isDaily ? _activeDays : allWeekdays,
      notificationDays: isDaily ? _activeDays : _notificationDays,
      startDate: _startDate,
      endDate: _endDate,
      notificationTimeMinutes: _notificationsEnabled
          ? _notificationTime.hour * 60 + _notificationTime.minute
          : null,
    );
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    if (widget.habit != null) {
      Navigator.of(context).pop<NewHabitDefinition>(_buildResult());
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Create habit'),
          content: Text(
            'Save “${_nameController.text.trim()}” and add it to your active habits?',
          ),
          actions: [
            FilledButton.tonal(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Create'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      Navigator.of(context).pop<NewHabitDefinition>(_buildResult());
    }
  }

  Widget _sectionTitle(String title, [String? hint]) {
    return SectionHeader(
      title,
      hint: hint,
      padding: const EdgeInsets.only(top: AppSpacing.xxl, bottom: AppSpacing.m),
    );
  }

  /// Row of single-letter weekday chips; at least one day must stay selected.
  Widget _daysPicker(Set<int> selected, ValueChanged<Set<int>> onChanged) {
    return Wrap(
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.s,
      children: [
        for (final day in allWeekdays)
          FilterChip(
            label: Text(_weekdayNames[day]![0]),
            tooltip: _weekdayNames[day],
            selected: selected.contains(day),
            showCheckmark: false,
            onSelected: (on) {
              final next = {...selected};
              on ? next.add(day) : next.remove(day);
              if (next.isNotEmpty) {
                onChanged(next);
              }
            },
          ),
      ],
    );
  }

  Widget _goalInputs() {
    switch (_goalType) {
      case GoalType.yesNo:
        return SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: true, label: Text('Yes – do it')),
            ButtonSegment(value: false, label: Text('No – avoid it')),
          ],
          selected: {_yesNoDo},
          onSelectionChanged: (s) => setState(() => _yesNoDo = s.first),
        );
      case GoalType.numeric:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _targetController,
                decoration: const InputDecoration(labelText: 'Target'),
                keyboardType: TextInputType.number,
                validator: _validatePositiveInt,
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: TextFormField(
                controller: _unitController,
                decoration: const InputDecoration(
                  labelText: 'Unit (optional)',
                  hintText: 'e.g. pages',
                ),
              ),
            ),
          ],
        );
      case GoalType.time:
        String? validateTime(String? _) {
          final hours = int.tryParse(_hoursController.text.trim());
          final minutes = int.tryParse(_minutesController.text.trim());
          if (hours == null ||
              minutes == null ||
              hours < 0 ||
              minutes < 0 ||
              minutes > 59) {
            return 'Invalid time';
          }
          if (hours * 60 + minutes < 1) {
            return 'Enter at least 1 minute';
          }
          return null;
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _hoursController,
                decoration: const InputDecoration(labelText: 'Hours'),
                keyboardType: TextInputType.number,
                validator: validateTime,
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: TextFormField(
                controller: _minutesController,
                decoration: const InputDecoration(labelText: 'Minutes'),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDaily = _period == HabitPeriod.daily;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.habit == null ? 'New habit' : 'Edit habit'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppLayout.maxContentWidth,
          ),
          child: _form(isDaily),
        ),
      ),
      // Pinned to the bottom of the screen, outside the scrolling form.
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(
          AppSpacing.l,
          AppSpacing.s,
          AppSpacing.l,
          AppSpacing.l,
        ),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppLayout.maxContentWidth,
            ),
            child: FilledButton(onPressed: _submit, child: const Text('Save')),
          ),
        ),
      ),
    );
  }

  Widget _form(bool isDaily) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.l,
          AppSpacing.l,
          AppSpacing.l,
          AppSpacing.xxl,
        ),
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Name'),
            textCapitalization: TextCapitalization.sentences,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Enter a name';
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.l),
          TextFormField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Description',
              alignLabelWithHint: true,
            ),
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
          ),

          _sectionTitle(
            'Period',
            'Logged activities are evaluated against the goal in this period.',
          ),
          SegmentedButton<HabitPeriod>(
            segments: [
              const ButtonSegment(
                value: HabitPeriod.daily,
                label: Text('Daily'),
              ),
              ButtonSegment(
                value: HabitPeriod.weekly,
                label: const Text('Weekly'),
                // Weekly would force another goal type.
                enabled: !(_goalTypeLocked && _goalType == GoalType.yesNo),
              ),
            ],
            selected: {_period},
            onSelectionChanged: (s) => _setPeriod(s.first),
          ),
          if (isDaily) ...[
            _sectionTitle(
              'Days',
              'Logs on other days do not count to the goal.',
            ),
            _daysPicker(_activeDays, (d) => setState(() => _activeDays = d)),
          ],

          _sectionTitle(
            'Goal',
            _goalTypeLocked
                ? 'The goal type cannot be changed, because the habit already '
                      'has logged activities.'
                : null,
          ),
          SegmentedButton<GoalType>(
            segments: [
              ButtonSegment(
                value: GoalType.yesNo,
                label: const Text('Yes/No'),
                enabled: _goalTypeLocked
                    ? _goalType == GoalType.yesNo
                    : isDaily,
              ),
              ButtonSegment(
                value: GoalType.numeric,
                label: const Text('Numeric'),
                enabled: !_goalTypeLocked || _goalType == GoalType.numeric,
              ),
              ButtonSegment(
                value: GoalType.time,
                label: const Text('Time'),
                enabled: !_goalTypeLocked || _goalType == GoalType.time,
              ),
            ],
            selected: {_goalType},
            onSelectionChanged: (s) => setState(() => _goalType = s.first),
          ),
          const SizedBox(height: AppSpacing.l),
          _goalInputs(),

          _sectionTitle('Color'),
          HabitTintPicker(
            selected: _tint,
            onSelected: (tint) => setState(() => _tint = tint),
          ),

          _sectionTitle('Icon'),
          HabitIconPicker(
            selected: _icon,
            tint: _tint,
            onSelected: (icon) => setState(() => _pickedIcon = icon),
          ),

          _sectionTitle('Notifications'),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Remind me to log the activity'),
            value: _notificationsEnabled,
            onChanged: (on) => setState(() => _notificationsEnabled = on),
          ),
          if (_notificationsEnabled) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Time'),
              subtitle: Text(_formatNotificationTime(_notificationTime)),
              trailing: const Icon(AppIcons.time),
              onTap: _pickNotificationTime,
            ),
            if (isDaily)
              Text(
                'Sent on the selected habit days.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              )
            else
              _daysPicker(
                _notificationDays,
                (d) => setState(() => _notificationDays = d),
              ),
          ],

          _sectionTitle('Dates'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Start date'),
            subtitle: Text(_formatCalendarDate(_startDate)),
            trailing: const Icon(AppIcons.date),
            onTap: _pickStartDate,
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('End date'),
            subtitle: Text(
              _endDate == null ? 'None' : _formatCalendarDate(_endDate!),
            ),
            trailing: _endDate == null
                ? const Icon(AppIcons.date)
                : IconButton(
                    tooltip: 'Clear end date',
                    icon: const Icon(AppIcons.clear),
                    onPressed: () => setState(() => _endDate = null),
                  ),
            onTap: _pickEndDate,
          ),
        ],
      ),
    );
  }
}
