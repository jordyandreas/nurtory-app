import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/share/whatsapp.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/core/widgets/form_fields.dart';
import 'package:nurtory/core/widgets/large_text.dart';
import 'package:nurtory/l10n/l10n.dart';

/// Opens a log form as a sheet. Returns what the form saved, or null when it
/// was closed.
Future<T?> showLogSheet<T>(BuildContext context, WidgetBuilder builder) =>
    showModalBottomSheet<T>(
      context: context,
      // Cover the bottom bar, so no tab can be tapped behind the sheet.
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: builder,
    );

/// A short message at the bottom. With [shareText], it offers to send the log
/// to WhatsApp, like the web app does after saving.
void showLogMessage(BuildContext context, String text, {String? shareText}) {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final container = ProviderScope.containerOf(context, listen: false);

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(text),
        // Time to read the message and decide on the button.
        duration: Duration(seconds: shareText == null ? 4 : 8),
        action: shareText == null
            ? null
            : SnackBarAction(
                label: l10n.shareWhatsApp,
                onPressed: () async {
                  final opened = await container.read(shareOnWhatsAppProvider)(
                    shareText,
                  );
                  if (!opened) {
                    messenger.showSnackBar(
                      SnackBar(content: Text(l10n.shareFailed)),
                    );
                  }
                },
              ),
      ),
    );
}

/// Saving for a log form: one save at a time, and a failed save keeps the form
/// open with what was typed, so it can be tried again.
mixin LogFormSaving<W extends StatefulWidget> on State<W> {
  bool busy = false;
  bool failed = false;

  /// Writes [entry] and closes the sheet with it.
  Future<void> saveAndClose<T>(T entry, Future<void> Function() write) async {
    if (busy) return;
    setState(() {
      busy = true;
      failed = false;
    });
    try {
      await write();
      if (mounted) Navigator.pop(context, entry);
    } on Exception {
      // Nothing was saved, for example because the phone is full.
      if (!mounted) return;
      setState(() {
        busy = false;
        failed = true;
      });
    }
  }
}

/// What every log form has: a title, the date and time, the [fields] of this
/// kind of log, and the button. The button only works while [canSave].
class LogFormFrame extends ConsumerWidget {
  const new({
    required this.title,
    required this.loggedAt,
    required this.onLoggedAtChanged,
    required this.fields,
    required this.saveLabel,
    required this.canSave,
    required this.onSave,
    this.busy = false,
    this.failed = false,
    this.fieldChanges,
    this.leading = const [],
    this.dateLabel,
    this.timeLabel,
    super.key,
  });

  final String title;
  final DateTime loggedAt;
  final ValueChanged<DateTime> onLoggedAtChanged;
  final List<Widget> fields;
  final String saveLabel;
  final bool Function() canSave;
  final VoidCallback onSave;
  final bool busy;
  final bool failed;

  /// Typing in a field changes [canSave] without a rebuild of the form, so
  /// the button listens to the fields itself.
  final Listenable? fieldChanges;

  /// Shown between the title and the date, for what decides the rest.
  final List<Widget> leading;

  /// Instead of the general "Tanggal" and "Jam".
  final String? dateLabel;
  final String? timeLabel;

  Future<void> _pickDate(BuildContext context, WidgetRef ref) async {
    final now = ref.read(clockProvider)();
    final date = await showDatePicker(
      context: context,
      initialDate: loggedAt.isAfter(now) ? now : loggedAt,
      firstDate: DateTime(2000),
      lastDate: now,
    );
    if (date == null) return;
    onLoggedAtChanged(
      DateTime(date.year, date.month, date.day, loggedAt.hour, loggedAt.minute),
    );
  }

  Future<void> _pickTime(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(loggedAt),
    );
    if (time == null) return;
    onLoggedAtChanged(
      DateTime(
        loggedAt.year,
        loggedAt.month,
        loggedAt.day,
        time.hour,
        time.minute,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);

    final date = PickerField(
      label: dateLabel ?? l10n.logDate,
      value: formats.shortDate(loggedAt),
      icon: Icons.calendar_today_outlined,
      onTap: () => _pickDate(context, ref),
    );
    final time = PickerField(
      label: timeLabel ?? l10n.logTime,
      value: formats.time(loggedAt),
      icon: Icons.schedule,
      onTap: () => _pickTime(context),
    );

    return Padding(
      // Stay above the keyboard.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Gap.lg,
                  children: [
                    Text(title, style: theme.textTheme.titleLarge),
                    ...leading,
                    if (context.isLargeText) ...[
                      date,
                      time,
                    ] else
                      Row(
                        spacing: Gap.md,
                        children: [
                          Expanded(child: date),
                          Expanded(child: time),
                        ],
                      ),
                    ...fields,
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(Gap.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Gap.md,
                children: [
                  if (failed)
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        l10n.logSaveError,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ),
                  ListenableBuilder(
                    listenable: fieldChanges ?? const _NoChanges(),
                    builder: (_, _) => FilledButton(
                      onPressed: busy || !canSave() ? null : onSave,
                      child: Text(saveLabel),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoChanges implements Listenable {
  const new();

  @override
  void addListener(VoidCallback listener) {}

  @override
  void removeListener(VoidCallback listener) {}
}
