import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_dimens.dart';

/// A label above its field, the way every log form looks.
class LabeledField extends StatelessWidget {
  const new({required this.label, required this.child, super.key});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: Theme.of(context).textTheme.titleSmall),
      const SizedBox(height: Gap.sm),
      child,
    ],
  );
}

/// Picks one of a few options. Wraps to more lines on a narrow phone.
class ChoicePills<T> extends StatelessWidget {
  const new({
    required this.options,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  /// The text for each option.
  final Map<T, String> options;
  final T? selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: Gap.sm,
    children: [
      for (final MapEntry(key: option, value: label) in options.entries)
        ChoiceChip(
          label: Text(label),
          selected: option == selected,
          // Tapping the chosen one again keeps it.
          onSelected: (_) => onSelected(option),
        ),
    ],
  );
}

/// Whole numbers only, with shortcuts for common values.
class NumberField extends StatelessWidget {
  const new({
    required this.label,
    required this.hint,
    required this.controller,
    required this.presets,
    super.key,
  });

  final String label;
  final String hint;
  final TextEditingController controller;

  /// The text for each shortcut.
  final Map<int, String> presets;

  @override
  Widget build(BuildContext context) => LabeledField(
    label: label,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          label: label,
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(4),
            ],
            decoration: InputDecoration(hintText: hint),
          ),
        ),
        const SizedBox(height: Gap.sm),
        ListenableBuilder(
          listenable: controller,
          builder: (_, _) => ChoicePills(
            options: presets,
            selected: int.tryParse(controller.text),
            onSelected: (value) {
              controller.text = '$value';
              // Makes room for the save button again.
              FocusScope.of(context).unfocus();
            },
          ),
        ),
      ],
    ),
  );
}

/// Looks like an input, but opens a picker.
class PickerField extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => LabeledField(
    label: label,
    child: Semantics(
      button: true,
      label: label,
      child: InkWell(
        borderRadius: const BorderRadius.all(Radius.circular(Corner.control)),
        onTap: onTap,
        child: InputDecorator(
          decoration: InputDecoration(suffixIcon: Icon(icon, size: 20)),
          child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ),
    ),
  );
}
