import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/time/calendar.dart';

/// A row of days, with the newest on the right and no end to the left.
class DayStrip extends StatefulWidget {
  const new({
    required this.newest,
    required this.selected,
    required this.isMarked,
    required this.onSelected,
    super.key,
  });

  final DateTime newest;
  final DateTime selected;

  /// Whether a day gets a dot, because something was logged.
  final bool Function(DateTime day) isMarked;
  final ValueChanged<DateTime> onSelected;

  @override
  State<DayStrip> createState() => _DayStripState();
}

class _DayStripState extends State<DayStrip> {
  static const double _sidePadding = Gap.md;

  final _scroll = ScrollController();

  @override
  void didUpdateWidget(DayStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected != oldWidget.selected) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showSelected());
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  double get _dayWidth =>
      max(minTouchTarget, MediaQuery.textScalerOf(context).scale(36));

  /// A day chosen elsewhere, such as in the calendar, may be far away. A
  /// tapped day is already in view and stays where it is.
  void _showSelected() {
    if (!mounted || !_scroll.hasClients) return;
    final start =
        _sidePadding + daysBetween(widget.selected, widget.newest) * _dayWidth;
    final end = start + _dayWidth;
    final position = _scroll.position;
    final viewport = position.viewportDimension;
    if (start >= position.pixels && end <= position.pixels + viewport) return;
    _scroll.jumpTo(max(0, start - (viewport - _dayWidth) / 2));
  }

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);

    return SizedBox(
      height: scaler.scale(36) + 28,
      child: ListView.builder(
        controller: _scroll,
        scrollDirection: Axis.horizontal,
        // Starts at the newest day, which is index 0.
        reverse: true,
        padding: const EdgeInsets.symmetric(horizontal: _sidePadding),
        itemExtent: _dayWidth,
        itemBuilder: (_, index) {
          final day = addDays(widget.newest, -index);
          return _Day(
            day,
            isSelected: day == widget.selected,
            isMarked: widget.isMarked(day),
            onTap: () => widget.onSelected(day),
          );
        },
      ),
    );
  }
}

class _Day extends StatelessWidget {
  const new(
    this.day, {
    required this.isSelected,
    required this.isMarked,
    required this.onTap,
  });

  final DateTime day;
  final bool isSelected;
  final bool isMarked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final formats = context.formats;

    return Semantics(
      button: true,
      selected: isSelected,
      label: formats.fullDate(day),
      excludeSemantics: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Material(
          color: isSelected ? colors.primary : Colors.transparent,
          borderRadius: const BorderRadius.all(Radius.circular(Corner.message)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  formats.weekday(day),
                  maxLines: 1,
                  style: theme.textTheme.labelSmall!.copyWith(
                    color: isSelected
                        ? colors.onPrimary
                        : colors.onSurfaceVariant,
                  ),
                ),
                Text(
                  '${day.day}',
                  style: theme.textTheme.titleSmall!.copyWith(
                    color: isSelected ? colors.onPrimary : colors.onSurface,
                  ),
                ),
                const SizedBox(height: Gap.xs),
                SizedBox.square(
                  dimension: 6,
                  child: isMarked
                      ? DecoratedBox(
                          key: const ValueKey('mark'),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? colors.onPrimary
                                : colors.primary,
                            shape: BoxShape.circle,
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
