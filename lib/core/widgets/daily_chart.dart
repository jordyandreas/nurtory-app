import 'dart:math';

import 'package:flutter/semantics.dart' show SemanticsProperties;
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/widgets/chart_scale.dart';
import 'package:nurtory/l10n/l10n.dart';

/// One day of a [DailyChart].
typedef ChartDay = ({DateTime day, int value});

/// A number for each day of a period, as a line over the days, like the web
/// app's chart. Tapping near a day shows its number.
///
/// Drawn with a [CustomPainter] instead of a charting package: it is one
/// simple shape, and the painter gives each day to the screen reader.
class DailyChart extends StatefulWidget {
  const new({
    required this.days,
    required this.today,
    required this.title,
    required this.hint,
    required this.pointLabel,
    this.valueLabel,
    super.key,
  }) : assert(days.length > 1, 'A chart needs more than one day');

  /// Oldest first.
  final List<ChartDay> days;
  final DateTime today;
  final String title;
  final String hint;

  /// What the screen reader says for a day, for example
  /// `3 minum pada Sel, 15 Des 2026`.
  final String Function(int value, String date) pointLabel;

  /// How a value is written, for example `2j 5m` for minutes of sleep.
  /// Plain numbers when null.
  final String Function(int value)? valueLabel;

  /// More days than this only get a few dates below the chart, and no
  /// numbers above the points, because they would overlap.
  static const roomyDays = 7;

  @override
  State<DailyChart> createState() => _DailyChartState();
}

class _DailyChartState extends State<DailyChart> {
  /// The day whose number is shown.
  int? _selected;

  @override
  void didUpdateWidget(DailyChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Another period has other days.
    if (oldWidget.days.length != widget.days.length ||
        oldWidget.days.first.day != widget.days.first.day) {
      _selected = null;
    }
  }

  void _toggle(int index) =>
      setState(() => _selected = _selected == index ? null : index);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    final days = widget.days;
    final valueText = widget.valueLabel ?? formats.number;
    final hasValues = days.any((day) => day.value > 0);
    final isWide = days.length > DailyChart.roomyDays;
    String dateOf(DateTime day) => formats.weekdayDate(day);
    String labelOf(int index) {
      final day = days[index].day;
      if (day == widget.today) return l10n.today;
      return isWide ? formats.dayMonth(day) : formats.number(day.day);
    }

    final selected = _selected;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.xs,
      children: [
        Text(widget.title, style: theme.textTheme.titleSmall),
        Text(formats.span(days.first.day, days.last.day), style: muted),
        Text(widget.hint, style: muted),
        const SizedBox(height: Gap.xs),
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            border: Border.all(color: theme.colorScheme.outlineVariant),
            borderRadius: const BorderRadius.all(
              Radius.circular(Corner.message),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(Gap.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Gap.xs,
              children: [
                if (!hasValues)
                  Text(
                    l10n.chartEmpty,
                    style: muted,
                    textAlign: TextAlign.center,
                  ),
                Stack(
                  children: [
                    _Plot(
                      days: days,
                      labels: [
                        for (var i = 0; i < days.length; i++) labelOf(i),
                      ],
                      todayIndex: days.indexWhere(
                        (day) => day.day == widget.today,
                      ),
                      pointLabels: [
                        for (final day in days)
                          widget.pointLabel(day.value, dateOf(day.day)),
                      ],
                      showValues: !isWide,
                      valueText: valueText,
                      selected: selected,
                      onTap: _toggle,
                    ),
                    if (selected != null)
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: _Bubble(
                            date: dateOf(days[selected].day),
                            value: valueText(days[selected].value),
                            onClose: () => setState(() => _selected = null),
                          ),
                        ),
                      ),
                  ],
                ),
                if (selected == null && isWide && hasValues)
                  Text(
                    l10n.chartTapHint,
                    style: muted,
                    textAlign: TextAlign.center,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// The number of the chosen day, above the chart.
class _Bubble extends StatelessWidget {
  const new({required this.date, required this.value, required this.onClose});

  final String date;
  final String value;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      liveRegion: true,
      child: Material(
        color: theme.colorScheme.surface,
        elevation: 2,
        borderRadius: const BorderRadius.all(Radius.circular(Gap.sm)),
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: Gap.md),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              MergeSemantics(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      date,
                      style: theme.textTheme.labelSmall!.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(value, style: theme.textTheme.titleSmall),
                  ],
                ),
              ),
              IconButton(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                icon: const Icon(Icons.close, size: 18),
                onPressed: onClose,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Where everything goes, worked out once for the painter and for taps.
class _Layout {
  new({
    required Size size,
    required this.count,
    required this.max,
    required double left,
    required double right,
    required this.top,
    required double bottom,
  }) : start = left,
       end = size.width - right,
       baseline = size.height - bottom;

  final int count;
  final int max;
  final double start;
  final double end;
  final double top;
  final double baseline;

  double x(int index) => start + index / (count - 1) * (end - start);
  double y(num value) => baseline - (baseline - top) * value / max;
}

class _Plot extends StatelessWidget {
  const new({
    required this.days,
    required this.labels,
    required this.todayIndex,
    required this.pointLabels,
    required this.showValues,
    required this.valueText,
    required this.selected,
    required this.onTap,
  });

  final List<ChartDay> days;

  /// Below each point.
  final List<String> labels;

  /// -1 when today is not in the chart.
  final int todayIndex;
  final List<String> pointLabels;
  final bool showValues;
  final String Function(int value) valueText;
  final int? selected;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    final styles = _Styles(theme);
    TextPainter measure(String text, TextStyle style) => TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout();

    final max = days.map((day) => day.value).reduce(_max);
    final ticks = chartTicks(max);
    // Zero needs no unit, as on the web.
    final tickLabels = [
      for (final tick in ticks)
        if (tick == 0) '0' else valueText(tick),
    ];
    final tickWidth = tickLabels
        .map((tick) => measure(tick, styles.axis).width)
        .reduce(_maxDouble);
    final labelHeight = measure('0', styles.axis).height;
    final valueHeight = measure('0', styles.value).height;
    final isRoomy = showValues;
    // Centered dates stick out by half their width at both ends.
    final firstHalf = isRoomy
        ? measure(labels.first, styles.axis).width / 2
        : 0;
    final lastHalf = isRoomy ? measure(labels.last, styles.axis).width / 2 : 0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(
          constraints.maxWidth,
          120 + labelHeight + valueHeight,
        );
        final layout = _Layout(
          size: size,
          count: days.length,
          max: ticks.last,
          left: _maxDouble(tickWidth + Gap.sm, firstHalf + Gap.xs),
          right: _maxDouble(Gap.md, lastHalf + Gap.xs),
          top: valueHeight + Gap.sm,
          bottom: labelHeight + Gap.sm,
        );

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) => onTap(
            nearestPoint(
              details.localPosition.dx,
              count: days.length,
              start: layout.start,
              end: layout.end,
            ),
          ),
          child: CustomPaint(
            size: size,
            painter: _ChartPainter(
              layout: layout,
              days: days,
              ticks: ticks,
              tickLabels: tickLabels,
              valueText: valueText,
              labels: labels,
              todayIndex: todayIndex,
              pointLabels: pointLabels,
              showValues: showValues,
              selected: selected,
              styles: styles,
              scaler: scaler,
            ),
          ),
        );
      },
    );
  }

  static int _max(int a, int b) => max(a, b);
}

double _maxDouble(num a, num b) => max(a, b).toDouble();

@immutable
class _Styles {
  new(ThemeData theme)
    : line = theme.colorScheme.primary,
      grid = theme.colorScheme.outlineVariant,
      empty = theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.35),
      background = theme.colorScheme.surface,
      axis = theme.textTheme.labelSmall!.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
      today = theme.textTheme.labelSmall!.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w700,
      ),
      value = theme.textTheme.labelSmall!.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w700,
      );

  final Color line;
  final Color grid;
  final Color empty;
  final Color background;
  final TextStyle axis;
  final TextStyle today;
  final TextStyle value;
}

class _ChartPainter extends CustomPainter {
  new({
    required this.layout,
    required this.days,
    required this.ticks,
    required this.tickLabels,
    required this.valueText,
    required this.labels,
    required this.todayIndex,
    required this.pointLabels,
    required this.showValues,
    required this.selected,
    required this.styles,
    required this.scaler,
  });

  final _Layout layout;
  final List<ChartDay> days;
  final List<int> ticks;
  final List<String> tickLabels;
  final String Function(int value) valueText;
  final List<String> labels;
  final int todayIndex;
  final List<String> pointLabels;
  final bool showValues;
  final int? selected;
  final _Styles styles;
  final TextScaler scaler;

  TextPainter _text(String text, TextStyle style) => TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    textScaler: scaler,
  )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      for (var i = 0; i < days.length; i++)
        Offset(layout.x(i), layout.y(days[i].value)),
    ];

    // The scale on the left, with a line across for each number.
    final grid = Paint()
      ..color = styles.grid
      ..strokeWidth = 1;
    for (var i = 0; i < ticks.length; i++) {
      final y = layout.y(ticks[i]);
      canvas.drawLine(Offset(layout.start, y), Offset(size.width, y), grid);
      final label = _text(tickLabels[i], styles.axis);
      label.paint(
        canvas,
        Offset(layout.start - Gap.sm - label.width, y - label.height / 2),
      );
    }

    if (days.any((day) => day.value > 0)) {
      final line = Path()..addPolygon(points, false);
      final area = Path()
        ..moveTo(points.first.dx, layout.baseline)
        ..addPolygon(points, false)
        ..lineTo(points.last.dx, layout.baseline)
        ..close();
      canvas
        ..drawPath(
          area,
          Paint()
            ..shader =
                LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    styles.line.withValues(alpha: 0.28),
                    styles.line.withValues(alpha: 0.03),
                  ],
                ).createShader(
                  Rect.fromLTRB(0, layout.top, size.width, layout.baseline),
                ),
        )
        ..drawPath(
          line,
          Paint()
            ..color = styles.line
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..strokeJoin = StrokeJoin.round
            ..strokeCap = StrokeCap.round,
        );
    }

    for (var i = 0; i < days.length; i++) {
      final point = points[i];
      final value = days[i].value;
      if (showValues && value > 0) {
        final label = _text(valueText(value), styles.value);
        label.paint(
          canvas,
          point - Offset(label.width / 2, label.height + Gap.xs),
        );
      }
      if (i == selected) {
        canvas
          ..drawCircle(point, 6, Paint()..color = styles.background)
          ..drawCircle(point, 5, Paint()..color = styles.line);
      } else {
        canvas.drawCircle(
          point,
          value > 0 ? 3.5 : 2.5,
          Paint()..color = value > 0 ? styles.line : styles.empty,
        );
      }
    }

    // Dates below. With many days only a few, and the ends line up with the
    // edges instead of sticking out.
    final indexes = showValues
        ? [for (var i = 0; i < days.length; i++) i]
        : chartAnchors(days.length);
    for (final i in indexes) {
      final label = _text(
        labels[i],
        i == todayIndex ? styles.today : styles.axis,
      );
      final x = points[i].dx;
      final left = showValues
          ? x - label.width / 2
          : i == 0
          ? x
          : i == days.length - 1
          ? x - label.width
          : x - label.width / 2;
      label.paint(canvas, Offset(left, layout.baseline + Gap.sm / 2));
    }
  }

  /// Each day is a strip from top to bottom, so a screen reader user can hear
  /// the days one after another, or by moving a finger across.
  @override
  SemanticsBuilderCallback get semanticsBuilder => (size) {
    final half = days.length > 1
        ? (layout.x(1) - layout.x(0)) / 2
        : size.width / 2;
    return [
      for (var i = 0; i < days.length; i++)
        CustomPainterSemantics(
          key: ValueKey(i),
          rect: Rect.fromLTRB(
            max(0, layout.x(i) - half),
            0,
            min(size.width, layout.x(i) + half),
            size.height,
          ),
          // Only read out, because each label already has the number. With
          // 30 days a strip is too narrow to be a button.
          properties: SemanticsProperties(
            label: pointLabels[i],
            textDirection: TextDirection.ltr,
          ),
        ),
    ];
  };

  @override
  bool shouldRepaint(_ChartPainter old) =>
      old.days != days ||
      old.selected != selected ||
      old.labels != labels ||
      old.styles != styles ||
      old.scaler != scaler ||
      old.layout.end != layout.end;

  @override
  bool shouldRebuildSemantics(_ChartPainter old) =>
      old.pointLabels != pointLabels || old.layout.end != layout.end;
}
