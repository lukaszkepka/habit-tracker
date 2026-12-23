import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/domain/habit_definition.dart';
import '../l10n/l10n.dart';
import '../ui/theme/app_tokens.dart';

/// Label of a yes/no answer; [met] tells whether the goal was met.
String yesNoAnswerLabel(
  AppLocalizations l10n,
  HabitDefinition habit,
  bool met,
) => habit.yesNoDo
    ? (met ? l10n.answerDone : l10n.answerNotDone)
    : (met ? l10n.answerAvoided : l10n.answerSlipped);

/// Inputs for the logged value, depending on the goal type of [habit].
/// Must be placed in a [Form]; saving the form calls [onSaved] with the
/// value as stored in the log (count, minutes, or 1/0 for yes/no goals).
class ActivityValueFields extends StatefulWidget {
  const ActivityValueFields({
    super.key,
    required this.habit,
    required this.onSaved,
  });

  final HabitDefinition habit;
  final ValueChanged<int> onSaved;

  @override
  State<ActivityValueFields> createState() => _ActivityValueFieldsState();
}

class _ActivityValueFieldsState extends State<ActivityValueFields> {
  static const _maxMinutes = 24 * 60;

  final _countController = TextEditingController(text: '1');
  final _hoursController = TextEditingController(text: '0');
  final _minutesController = TextEditingController();

  @override
  void dispose() {
    _countController.dispose();
    _hoursController.dispose();
    _minutesController.dispose();
    super.dispose();
  }

  /// An empty field counts as 0.
  int get _totalMinutes =>
      (int.tryParse(_hoursController.text) ?? 0) * 60 +
      (int.tryParse(_minutesController.text) ?? 0);

  @override
  Widget build(BuildContext context) => switch (widget.habit.goalType) {
    GoalType.yesNo => _yesNo(),
    GoalType.numeric => _numeric(),
    GoalType.time => _time(),
  };

  Widget _yesNo() {
    final l10n = context.l10n;
    return FormField<bool>(
      validator: (met) => met == null ? l10n.chooseAnswer : null,
      onSaved: (met) => widget.onSaved(met! ? 1 : 0),
      builder: (field) {
        final theme = Theme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<bool>(
              emptySelectionAllowed: true,
              segments: [
                for (final met in [true, false])
                  ButtonSegment(
                    value: met,
                    label: Text(yesNoAnswerLabel(l10n, widget.habit, met)),
                  ),
              ],
              selected: {?field.value},
              onSelectionChanged: (s) => field.didChange(s.firstOrNull),
            ),
            if (field.errorText case final error?) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                error,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _numeric() {
    final l10n = context.l10n;
    final unit = widget.habit.goalUnit;
    return TextFormField(
      controller: _countController,
      decoration: InputDecoration(labelText: l10n.value, suffixText: unit),
      keyboardType: TextInputType.number,
      inputFormatters: _digits(6),
      validator: (text) =>
          (int.tryParse(text ?? '') ?? 0) < 1 ? l10n.enterPositiveNumber : null,
      onSaved: (text) => widget.onSaved(int.parse(text!)),
    );
  }

  Widget _time() {
    final l10n = context.l10n;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextFormField(
            controller: _hoursController,
            decoration: InputDecoration(
              labelText: l10n.hours,
              errorMaxLines: 2,
            ),
            keyboardType: TextInputType.number,
            inputFormatters: _digits(2),
            validator: (_) => _totalMinutes < 1
                ? l10n.enterAtLeastOneMinute
                : _totalMinutes > _maxMinutes
                ? l10n.enterAtMostOneDay
                : null,
            onSaved: (_) => widget.onSaved(_totalMinutes),
          ),
        ),
        const SizedBox(width: AppSpacing.m),
        Expanded(
          child: TextFormField(
            controller: _minutesController,
            decoration: InputDecoration(labelText: l10n.minutes),
            keyboardType: TextInputType.number,
            inputFormatters: _digits(4),
          ),
        ),
      ],
    );
  }

  static List<TextInputFormatter> _digits(int maxLength) => [
    FilteringTextInputFormatter.digitsOnly,
    LengthLimitingTextInputFormatter(maxLength),
  ];
}
