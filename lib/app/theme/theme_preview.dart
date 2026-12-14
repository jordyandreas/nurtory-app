import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/language/language_button.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/app/theme/app_theme.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/l10n/l10n.dart';

/// Temporary home screen for reviewing the theme.
/// Delete it when the tab navigation lands.
class ThemePreview extends StatefulWidget {
  const new({super.key});

  @override
  State<ThemePreview> createState() => _ThemePreviewState();
}

class _ThemePreviewState extends State<ThemePreview> {
  int _amount = 60;
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = context.appColors;
    final l10n = context.l10n;
    final formats = context.formats;
    final sampleTime = DateTime(2026, 1, 15, 16, 23);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nurtory'),
        actions: const [LanguageButton()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Gap.lg),
        children: [
          Text(l10n.greetingMorning, style: text.headlineSmall),
          Text(
            l10n.previewSubtitle,
            style: text.bodyMedium!.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Gap.lg),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(Gap.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.asleepNow, style: text.titleMedium),
                  const SizedBox(height: Gap.xs),
                  Text(
                    l10n.durationHoursMinutes(1, 45),
                    style: text.headlineMedium!.tabular,
                  ),
                  const SizedBox(height: Gap.xs),
                  Text(
                    '${formats.time(sampleTime)} · '
                    '${formats.date(sampleTime)} · '
                    '${formats.number(4.5)} kg',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Gap.lg),
          Wrap(
            spacing: Gap.sm,
            runSpacing: Gap.sm,
            children: [
              _Tag(l10n.navFeed, colors.feed),
              _Tag(l10n.navPump, colors.pump),
              _Tag(l10n.navDiaper, colors.diaper),
              _Tag(l10n.navSleep, colors.sleep),
            ],
          ),
          const SizedBox(height: Gap.xl),
          Text(l10n.previewForm, style: text.titleLarge),
          const SizedBox(height: Gap.md),
          Wrap(
            spacing: Gap.sm,
            children: [
              for (final ml in const [30, 60, 90, 120])
                ChoiceChip(
                  label: Text('$ml ml'),
                  selected: _amount == ml,
                  onSelected: (_) => setState(() => _amount = ml),
                ),
            ],
          ),
          const SizedBox(height: Gap.md),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: l10n.amountLabel,
              suffixText: 'ml',
            ),
          ),
          const SizedBox(height: Gap.md),
          TextField(
            decoration: InputDecoration(
              labelText: l10n.emailLabel,
              errorText: l10n.emailInvalid,
            ),
          ),
          const SizedBox(height: Gap.lg),
          FilledButton(onPressed: _showSaved, child: Text(l10n.save)),
          const SizedBox(height: Gap.sm),
          OutlinedButton(onPressed: () {}, child: Text(l10n.cancel)),
          const SizedBox(height: Gap.sm),
          FilledButton(onPressed: null, child: Text(l10n.previewDisabled)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_drink_outlined),
            label: l10n.navFeed,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bedtime_outlined),
            label: l10n.navSleep,
          ),
        ],
      ),
    );
  }

  void _showSaved() {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.l10n.feedSaved)));
  }
}

class _Tag extends StatelessWidget {
  const new(this.label, this.tone);

  final String label;
  final Tone tone;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: ShapeDecoration(
      color: tone.background,
      shape: const StadiumBorder(),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: Gap.md, vertical: Gap.sm),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge!
            .copyWith(color: tone.foreground),
      ),
    ),
  );
}
