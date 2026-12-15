import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/time/calendar.dart';
import 'package:nurtory/core/time/summary_period.dart';
import 'package:nurtory/l10n/l10n.dart';

enum _Choice { day, week, month, span }

/// Chooses which days a summary covers: the day picked in the history, the
/// last 7 or 30 days, or any range of dates.
class PeriodPicker extends StatelessWidget {
  const new({
    required this.period,
    required this.chosenDay,
    required this.today,
    required this.onChanged,
    super.key,
  });

  final SummaryPeriod period;
  final DateTime chosenDay;
  final DateTime today;
  final ValueChanged<SummaryPeriod> onChanged;

  _Choice get _current => switch (period) {
    ChosenDay() => .day,
    LastDays(count: 7) => .week,
    LastDays() => .month,
    DateSpan() => .span,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);

    final dayLabel = chosenDay == today
        ? l10n.today
        : formats.shortDate(chosenDay);
    String labelOf(_Choice choice) => switch (choice) {
      .day => dayLabel,
      .week => l10n.periodLastDays(7),
      .month => l10n.periodLastDays(30),
      .span => l10n.periodSpan,
    };
    final label = switch (period) {
      DateSpan(:final from, :final to) => formats.span(from, to),
      _ => labelOf(_current),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.xs,
      children: [
        PopupMenuButton<_Choice>(
          tooltip: l10n.periodChange,
          initialValue: _current,
          onSelected: (choice) => _choose(context, choice),
          itemBuilder: (_) => [
            for (final choice in _Choice.values)
              CheckedPopupMenuItem(
                value: choice,
                checked: choice == _current,
                child: Text(labelOf(choice)),
              ),
          ],
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: theme.colorScheme.outline),
              borderRadius: const BorderRadius.all(
                Radius.circular(Corner.control),
              ),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.md),
                child: Row(
                  spacing: Gap.sm,
                  children: [
                    Expanded(
                      child: Text(label, style: theme.textTheme.titleSmall),
                    ),
                    const Icon(Icons.expand_more, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (period is! ChosenDay)
          Text(
            l10n.periodHint,
            style: theme.textTheme.bodySmall!.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }

  Future<void> _choose(BuildContext context, _Choice choice) async {
    switch (choice) {
      case .day:
        onChanged(const ChosenDay());
      case .week:
        onChanged(const LastDays(7));
      case .month:
        onChanged(const LastDays(30));
      case .span:
        // Starts from the range shown before, or the last week like the web.
        final initial = switch (period) {
          DateSpan(:final from, :final to) => DateTimeRange(
            start: from,
            end: to,
          ),
          _ => DateTimeRange(start: addDays(today, -6), end: today),
        };
        final picked = await showDateRangePicker(
          context: context,
          firstDate: DateTime(2000),
          lastDate: today,
          initialDateRange: initial,
        );
        if (picked != null) onChanged(DateSpan(picked.start, picked.end));
    }
  }
}
