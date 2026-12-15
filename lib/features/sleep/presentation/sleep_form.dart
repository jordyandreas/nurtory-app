import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/format/log_texts.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/core/time/current_minute.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/log_form.dart';
import 'package:nurtory/features/sleep/domain/sleep_entry.dart';
import 'package:nurtory/features/sleep/domain/sleep_timeline.dart';
import 'package:nurtory/features/sleep/presentation/sleep_texts.dart';
import 'package:nurtory/features/sleep/sleep_providers.dart';
import 'package:nurtory/l10n/l10n.dart';
import 'package:uuid/uuid.dart';

/// Opens the form as a sheet, to log a sleep or a wake or to change
/// [initial]. Returns the saved moment, or null when the form was closed.
Future<SleepEntry?> showSleepForm(
  BuildContext context, {
  SleepEntry? initial,
}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final saved = await showLogSheet<SleepEntry>(
    context,
    (_) => SleepForm(initial: initial),
  );
  if (saved != null && context.mounted) {
    final l10n = context.l10n;
    final time = context.formats.time(saved.loggedAt.toDateTime());
    final entries = container.read(sleepEntriesProvider).value ?? const [];
    showLogMessage(context, switch ((initial, saved.kind)) {
      (_?, _) => l10n.sleepUpdated,
      (null, SleepKind.sleep) => l10n.sleepStarted(time),
      (null, SleepKind.wake) => l10n.sleepWoke(time),
    }, shareText: l10n.sleepShareText(saved, entries));
  }
  return saved;
}

class SleepForm extends ConsumerStatefulWidget {
  const new({this.initial, super.key});

  /// The moment to change. Null for a new one.
  final SleepEntry? initial;

  @override
  ConsumerState<SleepForm> createState() => _SleepFormState();
}

class _SleepFormState extends ConsumerState<SleepForm>
    with LogFormSaving<SleepForm> {
  late DateTime _loggedAt;

  /// What the parent chose. Until then the form suggests a wake while the
  /// baby sleeps, like the web app.
  SleepKind? _chosenKind;

  @override
  void initState() {
    super.initState();
    _loggedAt =
        widget.initial?.loggedAt.toDateTime() ?? ref.read(clockProvider)();
    _chosenKind = widget.initial?.kind;
  }

  /// The clock fields have no seconds, so the current minute is allowed even
  /// when the clock is a little behind, as on the web.
  bool _inFuture(DateTime now) =>
      LogTime.from(_loggedAt)
          .toDateTime()
          .isAfter(now.add(const Duration(minutes: 1)));

  Future<void> _save(SleepKind kind) async {
    final repository = ref.read(sleepRepositoryProvider);
    if (repository == null) return;
    // An edit keeps the id, so the server changes the same row.
    final entry = SleepEntry(
      id: widget.initial?.id ?? const Uuid().v4(),
      loggedAt: LogTime.from(_loggedAt),
      kind: kind,
    );
    await saveAndClose(entry, () => repository.save(entry));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isNew = widget.initial == null;
    final now = ref.watch(currentMinuteProvider);
    final timeline = SleepTimeline(
      ref.watch(sleepEntriesProvider).value ?? const [],
    );
    // Only a new moment can end the running sleep.
    final active = isNew ? timeline.activeSleep : null;
    final kind =
        _chosenKind ?? (active != null ? SleepKind.wake : SleepKind.sleep);
    final isSleep = kind == SleepKind.sleep;
    final inFuture = _inFuture(now);

    return LogFormFrame(
      title: isNew ? l10n.sleepAdd : l10n.sleepEdit,
      loggedAt: _loggedAt,
      onLoggedAtChanged: (value) => setState(() => _loggedAt = value),
      dateLabel: isSleep ? l10n.sleepStartDate : l10n.sleepEndDate,
      timeLabel: isSleep ? l10n.sleepStart : l10n.sleepEnd,
      busy: busy,
      failed: failed,
      canSave: () => !inFuture,
      onSave: () => _save(kind),
      saveLabel: !isNew
          ? l10n.logSaveChanges
          : isSleep
          ? l10n.sleepSaveSleep
          : l10n.sleepSaveWake,
      leading: [
        if (active != null) _AsleepCard(active, now: now),
        if (active != null && timeline.forgotWake(now))
          _Warning(l10n.sleepForgotWake),
        _KindChoice(
          kind,
          onChanged: (value) => setState(() => _chosenKind = value),
        ),
      ],
      fields: [if (inFuture) _Warning(l10n.sleepInFuture)],
    );
  }
}

/// Since when the baby sleeps, and for how long so far.
class _AsleepCard extends StatelessWidget {
  const new(this.active, {required this.now});

  final SleepEntry active;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final tone = context.appColors.sleep;
    final elapsed = SleepTimeline.elapsedSince(active, now);

    return MergeSemantics(
      child: Card(
        color: tone.background,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(Corner.card)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(Gap.lg),
          child: Row(
            spacing: Gap.md,
            children: [
              IconTheme.merge(
                data: IconThemeData(color: tone.foreground),
                child: const AppIcon(AppIcons.sleep),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.sleepAsleepSince(
                        context.formats.time(active.loggedAt.toDateTime()),
                      ),
                      style: text.labelLarge!.copyWith(color: tone.foreground),
                    ),
                    Text(
                      l10n.duration(Duration(minutes: elapsed)),
                      style: text.headlineSmall!.copyWith(
                        color: tone.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KindChoice extends StatelessWidget {
  const new(this.kind, {required this.onChanged});

  final SleepKind kind;
  final ValueChanged<SleepKind> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.sm,
      children: [
        Text(
          l10n.sleepMomentLabel,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        SegmentedButton<SleepKind>(
          segments: [
            ButtonSegment(
              value: SleepKind.sleep,
              label: Text(l10n.sleepMomentSleep),
            ),
            ButtonSegment(
              value: SleepKind.wake,
              label: Text(l10n.sleepMomentWake),
            ),
          ],
          selected: {kind},
          showSelectedIcon: false,
          onSelectionChanged: (selected) => onChanged(selected.single),
        ),
      ],
    );
  }
}

class _Warning extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      liveRegion: true,
      child: Text(
        text,
        style: theme.textTheme.bodyMedium!.copyWith(
          color: theme.colorScheme.error,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
