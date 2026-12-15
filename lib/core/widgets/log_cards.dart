import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/current_minute.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/large_text.dart';
import 'package:nurtory/l10n/l10n.dart';

/// When something was last logged, and how long ago that is.
class LastLogCard extends ConsumerWidget {
  const new({
    required this.loggedAt,
    required this.details,
    required this.tone,
    this.label,
    super.key,
  });

  final LogTime loggedAt;

  /// Under the time. Nothing is shown when it is empty.
  final String details;
  final Tone tone;

  /// Instead of "Terakhir", when a screen has more than one last log.
  final String? label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final (:time, :ago) = l10n.lastLogged(
      loggedAt,
      now: ref.watch(currentMinuteProvider),
      formats: context.formats,
    );

    return MergeSemantics(
      child: Card(
        color: tone.background,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(Corner.card)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Gap.lg),
          child: DefaultTextStyle.merge(
            style: TextStyle(color: tone.foreground),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label ?? l10n.logLast,
                  style: text.labelMedium!.copyWith(color: tone.foreground),
                ),
                // Parents ask how long ago, so that is the biggest text.
                Text(
                  ago ?? time,
                  style: text.headlineSmall!.copyWith(color: tone.foreground),
                ),
                if ([if (ago != null) time, if (details.isNotEmpty) details]
                    case final parts when parts.isNotEmpty)
                  Text(parts.join(' · ')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One log in the history of a day.
class LogCard extends StatelessWidget {
  const new({
    required this.loggedAt,
    required this.icon,
    required this.tone,
    required this.title,
    required this.details,
    this.onTap,
    this.menu,
    super.key,
  });

  final LogTime loggedAt;
  final AppIcons icon;
  final Tone tone;
  final String title;

  /// Empty when nothing more is known.
  final String details;

  final VoidCallback? onTap;

  /// At the end of the card, such as a `LogMenu`.
  final Widget? menu;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final time = Text(
      context.formats.time(loggedAt.toDateTime()),
      style: text.titleSmall!.tabular,
    );

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            // One stop for screen readers, apart from the menu.
            child: MergeSemantics(
              child: InkWell(
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.all(Gap.md),
                  child: Row(
                    spacing: Gap.md,
                    children: [
                      if (!context.isLargeText)
                        // Wide enough for "10:23 PM", so the icons line up.
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            minWidth: MediaQuery.textScalerOf(context)
                                .scale(68),
                          ),
                          child: time,
                        ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: tone.background,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(Gap.sm),
                          child: IconTheme(
                            data: IconThemeData(
                              color: tone.foreground,
                              size: 20,
                            ),
                            child: AppIcon(icon),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (context.isLargeText) time,
                            Text(title, style: text.titleSmall),
                            if (details.isNotEmpty)
                              Text(
                                details,
                                style: text.bodyMedium!.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ?menu,
        ],
      ),
    );
  }
}
