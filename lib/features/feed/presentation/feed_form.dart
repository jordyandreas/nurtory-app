import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/logs/bottle_presets.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/core/widgets/form_fields.dart';
import 'package:nurtory/core/widgets/large_text.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_rules.dart';
import 'package:nurtory/features/feed/feed_providers.dart';
import 'package:nurtory/l10n/l10n.dart';
import 'package:uuid/uuid.dart';

/// Opens the form as a sheet, and confirms once the feed is saved. Returns the
/// saved feed, or null when the form was closed.
Future<FeedEntry?> showFeedForm(BuildContext context) async {
  final messenger = ScaffoldMessenger.of(context);
  final savedText = context.l10n.feedSaved;

  final saved = await showModalBottomSheet<FeedEntry>(
    context: context,
    // Cover the bottom bar, so no tab can be tapped behind the sheet.
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const FeedForm(),
  );

  if (saved != null) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(savedText)));
  }
  return saved;
}

enum _Kind { breastMilk, nursing, formula }

class FeedForm extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<FeedForm> createState() => _FeedFormState();
}

class _FeedFormState extends ConsumerState<FeedForm> {
  // Two fields, so switching the kind back and forth loses nothing.
  final _amount = TextEditingController();
  final _minutes = TextEditingController();

  late DateTime _loggedAt = ref.read(clockProvider)();
  _Kind _kind = _Kind.breastMilk;
  FeedSide _side = FeedSide.left;
  bool _busy = false;
  bool _failed = false;

  @override
  void dispose() {
    _amount.dispose();
    _minutes.dispose();
    super.dispose();
  }

  /// What would be saved now, or null while something is missing.
  FeedEntry? _entry(String id) {
    final loggedAt = LogTime.from(_loggedAt);
    if (_kind == _Kind.nursing) {
      final minutes = FeedRules.parseMinutes(_minutes.text);
      if (minutes == null) return null;
      return FeedEntry.nursing(
        id: id,
        loggedAt: loggedAt,
        side: _side,
        minutes: minutes,
      );
    }
    final amountMl = FeedRules.parseAmount(_amount.text);
    if (amountMl == null) return null;
    return FeedEntry.bottle(
      id: id,
      loggedAt: loggedAt,
      milk: _kind == _Kind.formula ? BottleMilk.formula : BottleMilk.breastMilk,
      amountMl: amountMl,
    );
  }

  Future<void> _save() async {
    final entry = _entry(const Uuid().v4());
    final repository = ref.read(feedRepositoryProvider);
    if (_busy || entry == null || repository == null) return;
    setState(() {
      _busy = true;
      _failed = false;
    });

    try {
      await repository.save(entry);
      if (mounted) Navigator.pop(context, entry);
    } on Exception {
      // Nothing was saved, for example because the phone is full. What was
      // typed stays, so it can be tried again.
      if (!mounted) return;
      setState(() {
        _busy = false;
        _failed = true;
      });
    }
  }

  Future<void> _pickDate() async {
    final now = ref.read(clockProvider)();
    final date = await showDatePicker(
      context: context,
      initialDate: _loggedAt.isAfter(now) ? now : _loggedAt,
      firstDate: DateTime(2000),
      lastDate: now,
    );
    if (date == null || !mounted) return;
    setState(
      () => _loggedAt = DateTime(
        date.year,
        date.month,
        date.day,
        _loggedAt.hour,
        _loggedAt.minute,
      ),
    );
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_loggedAt),
    );
    if (time == null || !mounted) return;
    setState(
      () => _loggedAt = DateTime(
        _loggedAt.year,
        _loggedAt.month,
        _loggedAt.day,
        time.hour,
        time.minute,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final theme = Theme.of(context);

    final date = PickerField(
      label: l10n.logDate,
      value: formats.shortDate(_loggedAt),
      icon: Icons.calendar_today_outlined,
      onTap: _pickDate,
    );
    final time = PickerField(
      label: l10n.logTime,
      value: formats.time(_loggedAt),
      icon: Icons.schedule,
      onTap: _pickTime,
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
                    Text(l10n.feedAdd, style: theme.textTheme.titleLarge),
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
                    LabeledField(
                      label: l10n.navFeed,
                      child: ChoicePills(
                        options: {
                          _Kind.breastMilk: l10n.feedBreastMilk,
                          _Kind.nursing: l10n.feedNursing,
                          _Kind.formula: l10n.feedFormula,
                        },
                        selected: _kind,
                        onSelected: (kind) => setState(() => _kind = kind),
                      ),
                    ),
                    if (_kind == _Kind.nursing) ...[
                      LabeledField(
                        label: l10n.feedSideLabel,
                        child: ChoicePills(
                          options: {
                            FeedSide.left: l10n.feedSideLeft,
                            FeedSide.right: l10n.feedSideRight,
                            FeedSide.both: l10n.feedSideBoth,
                          },
                          selected: _side,
                          onSelected: (side) => setState(() => _side = side),
                        ),
                      ),
                      NumberField(
                        key: const ValueKey('minutes'),
                        label: l10n.feedMinutesLabel,
                        hint: l10n.feedMinutesHint,
                        controller: _minutes,
                        presets: {
                          for (final minutes in FeedRules.minutePresets)
                            minutes: l10n.durationMinutes('$minutes'),
                        },
                      ),
                    ] else
                      NumberField(
                        key: const ValueKey('amount'),
                        label: l10n.feedAmountLabel,
                        hint: l10n.feedAmountHint,
                        controller: _amount,
                        presets: {
                          for (final ml in BottlePresets.defaults)
                            ml: l10n.feedAmount('$ml'),
                        },
                      ),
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
                  if (_failed)
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        l10n.logSaveError,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ),
                  ListenableBuilder(
                    listenable: Listenable.merge([_amount, _minutes]),
                    builder: (_, _) => FilledButton(
                      onPressed: _busy || _entry('') == null ? null : _save,
                      child: Text(l10n.feedAdd),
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
