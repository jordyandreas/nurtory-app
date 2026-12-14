import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/app/theme/app_theme.dart';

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

    return Scaffold(
      appBar: AppBar(title: const Text('Nurtory')),
      body: ListView(
        padding: const EdgeInsets.all(Gap.lg),
        children: [
          Text('Selamat pagi', style: text.headlineSmall),
          Text(
            'Contoh tampilan tema',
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
                  Text('Sedang tidur', style: text.titleMedium),
                  const SizedBox(height: Gap.xs),
                  Text('1 j 45 mnt', style: text.headlineMedium!.tabular),
                ],
              ),
            ),
          ),
          const SizedBox(height: Gap.lg),
          Wrap(
            spacing: Gap.sm,
            runSpacing: Gap.sm,
            children: [
              _Tag('Susu', colors.feed),
              _Tag('Pompa', colors.pump),
              _Tag('Popok', colors.diaper),
              _Tag('Tidur', colors.sleep),
            ],
          ),
          const SizedBox(height: Gap.xl),
          Text('Form', style: text.titleLarge),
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
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Jumlah', suffixText: 'ml'),
          ),
          const SizedBox(height: Gap.md),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Email',
              errorText: 'Email belum benar',
            ),
          ),
          const SizedBox(height: Gap.lg),
          FilledButton(onPressed: _showSaved, child: const Text('Simpan')),
          const SizedBox(height: Gap.sm),
          OutlinedButton(onPressed: () {}, child: const Text('Batal')),
          const SizedBox(height: Gap.sm),
          const FilledButton(onPressed: null, child: Text('Tidak aktif')),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.local_drink_outlined),
            label: 'Susu',
          ),
          NavigationDestination(
            icon: Icon(Icons.bedtime_outlined),
            label: 'Tidur',
          ),
        ],
      ),
    );
  }

  void _showSaved() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Susu tersimpan')));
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
