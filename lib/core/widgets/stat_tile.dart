import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/core/widgets/large_text.dart';

/// One number with what it means below it.
class StatTile extends StatelessWidget {
  const new({
    required this.value,
    required this.label,
    required this.tone,
    this.note,
    super.key,
  });

  final String value;
  final String label;
  final Tone tone;

  /// A small extra under the label, for example what is still running.
  final String? note;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return MergeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: tone.background.withValues(alpha: 0.4),
          borderRadius: const BorderRadius.all(Radius.circular(Corner.message)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Gap.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // A number split over two lines reads as two numbers, so a
              // long one shrinks instead. Large text stacks the tiles, which
              // gives them the whole width.
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  value,
                  maxLines: 1,
                  style: text.titleLarge!.tabular.copyWith(
                    color: tone.foreground,
                  ),
                ),
              ),
              Text(
                label,
                style: text.labelMedium!.copyWith(color: tone.foreground),
              ),
              if (note case final note?)
                Text(
                  note,
                  style: text.labelSmall!.copyWith(color: tone.foreground),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tiles of the same size next to each other.
class StatRow extends StatelessWidget {
  const new(this.tiles, {super.key});

  final List<StatTile> tiles;

  @override
  Widget build(BuildContext context) => context.isLargeText
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.sm,
          children: tiles,
        )
      : IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Gap.sm,
            children: [for (final tile in tiles) Expanded(child: tile)],
          ),
        );
}
