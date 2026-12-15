import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/logs/bottle_presets.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/core/widgets/form_fields.dart';
import 'package:nurtory/core/widgets/log_form.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/features/pump/domain/pump_rules.dart';
import 'package:nurtory/features/pump/presentation/pump_texts.dart';
import 'package:nurtory/features/pump/pump_providers.dart';
import 'package:nurtory/l10n/l10n.dart';
import 'package:uuid/uuid.dart';

/// Opens the form as a sheet, to add a session or to change [initial].
/// Returns the saved session, or null when the form was closed.
Future<PumpEntry?> showPumpForm(
  BuildContext context, {
  PumpEntry? initial,
}) async {
  final saved = await showLogSheet<PumpEntry>(
    context,
    (_) => PumpForm(initial: initial),
  );
  if (saved != null && context.mounted) {
    final l10n = context.l10n;
    showLogMessage(
      context,
      initial == null ? l10n.pumpSaved : l10n.pumpUpdated,
      shareText: l10n.pumpShareText(saved, context.formats),
    );
  }
  return saved;
}

class PumpForm extends ConsumerStatefulWidget {
  const new({this.initial, super.key});

  /// The session to change. Null for a new one.
  final PumpEntry? initial;

  @override
  ConsumerState<PumpForm> createState() => _PumpFormState();
}

class _PumpFormState extends ConsumerState<PumpForm>
    with LogFormSaving<PumpForm> {
  final _amount = TextEditingController();
  late DateTime _loggedAt;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _loggedAt = initial?.loggedAt.toDateTime() ?? ref.read(clockProvider)();
    _amount.text = initial?.amountMl.toString() ?? '';
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  /// What would be saved now, or null while the amount is missing.
  PumpEntry? _entry(String id) {
    final amountMl = PumpRules.parseAmount(_amount.text);
    if (amountMl == null) return null;
    return PumpEntry(
      id: id,
      loggedAt: LogTime.from(_loggedAt),
      amountMl: amountMl,
    );
  }

  Future<void> _save() async {
    // An edit keeps the id, so the server changes the same row.
    final entry = _entry(widget.initial?.id ?? const Uuid().v4());
    final repository = ref.read(pumpRepositoryProvider);
    if (entry == null || repository == null) return;
    await saveAndClose(entry, () => repository.save(entry));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LogFormFrame(
      title: widget.initial == null ? l10n.pumpAdd : l10n.pumpEdit,
      loggedAt: _loggedAt,
      onLoggedAtChanged: (value) => setState(() => _loggedAt = value),
      busy: busy,
      failed: failed,
      fieldChanges: _amount,
      canSave: () => _entry('') != null,
      onSave: _save,
      saveLabel: widget.initial == null ? l10n.pumpAdd : l10n.logSaveChanges,
      fields: [
        NumberField(
          label: l10n.pumpAmountLabel,
          hint: l10n.pumpAmountHint,
          controller: _amount,
          // The same shortcuts as a bottle, like in the web app.
          presets: {
            for (final ml in BottlePresets.defaults) ml: l10n.feedAmount('$ml'),
          },
        ),
      ],
    );
  }
}
