import 'package:flutter/material.dart';

import '../core/domain/habit_definition.dart';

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

const _weekdayLabels = {1: 'Mon', 2: 'Tue', 3: 'Wed', 4: 'Thu', 5: 'Fri', 6: 'Sat', 7: 'Sun'};

String? _validatePositiveInt(String? value) {
  final n = int.tryParse(value?.trim() ?? '');
  if (n == null || n < 1) {
    return 'Enter a whole number ≥ 1';
  }
  return null;
}

/// Create-habit form aligned with [docs/features/create_habit.md]: period,
/// goal, days, notifications, start/end date. Pops with a
/// [NewHabitDefinition] when creation is confirmed.
class CreateHabitPage extends StatefulWidget {
  const CreateHabitPage({super.key});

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
  Set<int> _activeDays = {...allWeekdays};
  Set<int> _notificationDays = {...allWeekdays};

  bool _notificationsEnabled = true;
  TimeOfDay _notificationTime = const TimeOfDay(hour: 9, minute: 0);

  late DateTime _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startDate = DateTime(now.year, now.month, now.day);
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

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Create habit'),
          content: Text(
            'Save “${_nameController.text.trim()}” and add it to your active habits?',
          ),
          actions: [
            TextButton(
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
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleSmall),
          if (hint != null) ...[
            const SizedBox(height: 4),
            Text(
              hint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Weekday chips; at least one day must stay selected.
  Widget _daysPicker(Set<int> selected, ValueChanged<Set<int>> onChanged) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final day in allWeekdays)
          FilterChip(
            label: Text(_weekdayLabels[day]!),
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
                decoration: const InputDecoration(
                  labelText: 'Target',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: _validatePositiveInt,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                controller: _unitController,
                decoration: const InputDecoration(
                  labelText: 'Unit (optional)',
                  hintText: 'e.g. pages',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        );
      case GoalType.time:
        String? validateTime(String? _) {
          final hours = int.tryParse(_hoursController.text.trim());
          final minutes = int.tryParse(_minutesController.text.trim());
          if (hours == null || minutes == null || hours < 0 || minutes < 0 || minutes > 59) {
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
                decoration: const InputDecoration(
                  labelText: 'Hours',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: validateTime,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextFormField(
                controller: _minutesController,
                decoration: const InputDecoration(
                  labelText: 'Minutes',
                  border: OutlineInputBorder(),
                ),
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
      appBar: AppBar(title: const Text('New habit')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter a name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
            ),

            _sectionTitle('Period', 'Logged activities are evaluated against the goal in this period.'),
            SegmentedButton<HabitPeriod>(
              segments: const [
                ButtonSegment(value: HabitPeriod.daily, label: Text('Daily')),
                ButtonSegment(value: HabitPeriod.weekly, label: Text('Weekly')),
              ],
              selected: {_period},
              onSelectionChanged: (s) => _setPeriod(s.first),
            ),
            if (isDaily) ...[
              _sectionTitle('Days', 'Logs on other days do not count to the goal.'),
              _daysPicker(_activeDays, (d) => setState(() => _activeDays = d)),
            ],

            _sectionTitle('Goal'),
            SegmentedButton<GoalType>(
              segments: [
                ButtonSegment(
                  value: GoalType.yesNo,
                  label: const Text('Yes/No'),
                  enabled: isDaily,
                ),
                const ButtonSegment(value: GoalType.numeric, label: Text('Numeric')),
                const ButtonSegment(value: GoalType.time, label: Text('Time')),
              ],
              selected: {_goalType},
              onSelectionChanged: (s) => setState(() => _goalType = s.first),
            ),
            const SizedBox(height: 12),
            _goalInputs(),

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
                trailing: const Icon(Icons.schedule),
                onTap: _pickNotificationTime,
              ),
              if (isDaily)
                Text(
                  'Sent on the selected habit days.',
                  style: Theme.of(context).textTheme.bodySmall,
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
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickStartDate,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('End date'),
              subtitle: Text(_endDate == null ? 'None' : _formatCalendarDate(_endDate!)),
              trailing: _endDate == null
                  ? const Icon(Icons.calendar_today)
                  : IconButton(
                      tooltip: 'Clear end date',
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(() => _endDate = null),
                    ),
              onTap: _pickEndDate,
            ),
          ],
        ),
      ),
      // Pinned to the bottom of the screen, outside the scrolling form.
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: FilledButton(onPressed: _submit, child: const Text('Save')),
      ),
    );
  }
}
