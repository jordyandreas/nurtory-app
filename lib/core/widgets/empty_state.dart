import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/widgets/app_icon.dart';

class EmptyState extends StatelessWidget {
  const new({
    required this.icon,
    required this.tone,
    required this.message,
    super.key,
  });

  final AppIcons icon;
  final Tone tone;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(Gap.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: tone.background,
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(Gap.xl),
              child: IconTheme(
                data: IconThemeData(color: tone.foreground, size: 32),
                child: AppIcon(icon),
              ),
            ),
          ),
          const SizedBox(height: Gap.lg),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    ),
  );
}
