import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_dimens.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/logs/bottle_presets.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/share/whatsapp.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/core/widgets/form_fields.dart';
import 'package:nurtory/core/widgets/large_text.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/domain/feed_rules.dart';
import 'package:nurtory/features/feed/feed_providers.dart';
import 'package:nurtory/features/feed/presentation/feed_texts.dart';
import 'package:nurtory/l10n/l10n.dart';
import 'package:uuid/uuid.dart';

/// Opens the form as a sheet, to add a feed or to change [initial]. Returns
/// the saved feed, or null when the form was closed.
Future<FeedEntry?> showFeedForm(
  BuildContext context, {
  FeedEntry? initial,
}) async {
  final saved = await showModalBottomSheet<FeedEntry>(
    context: context,
    // Cover the bottom bar, so no tab can be tapped behind the sheet.
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => FeedForm(initial: initial),
  );
  if (saved != null && context.mounted) {
    final l10n = context.l10n;
    showFeedMessage(
      context,
      initial == null ? l10n.feedSaved : l10n.feedUpdated,
      share: saved,
    );
  }
  return saved;
}

/// A short message at the bottom. With [share], it offers to send that feed
/// to WhatsApp, like the web app does after saving.
void showFeedMessage(BuildContext context, String text, {FeedEntry? share}) {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final shareText = share == null
      ? null
      : l10n.feedShareText(share, context.formats);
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

enum _Kind { breastMilk, nursing, formula }

class FeedForm extends ConsumerStatefulWidget {
  const new({this.initial, super.key});

  /// The feed to change. Null for a new one.
  final FeedEntry? initial;

  @override
  ConsumerState<FeedForm> createState() => _FeedFormState();
}

class _FeedFormState extends ConsumerState<FeedForm> {
  // Two fields, so switching the kind back and forth loses nothing.
  final _amount = TextEditingController();
  final _minutes = TextEditingController();

  late DateTime _loggedAt;
  _Kind _kind = _Kind.breastMilk;
  FeedSide _side = FeedSide.left;

  @override
  void initState() {
    super.initState();
    switch (widget.initial) {
      case null:
        _loggedAt = ref.read(clockProvider)();
      case Nursing(:final loggedAt, :final side, :final minutes):
        _loggedAt = loggedAt.toDateTime();
        _kind = _Kind.nursing;
        // The web app allows nursing without a side. Left, as in a new feed.
        _side = side ?? FeedSide.left;
        _minutes.text = minutes?.toString() ?? '';
      case BottleFeed(:final loggedAt, :final milk, :final amountMl):
        _loggedAt = loggedAt.toDateTime();
        _kind = milk == BottleMilk.formula ? _Kind.formula : _Kind.breastMilk;
        _amount.text = amountMl?.toString() ?? '';
    }
  }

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
    // An edit keeps the id, so the server changes the same row.
    final entry = _entry(widget.initial?.id ?? const Uuid().v4());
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
                    Text(
                      widget.initial == null ? l10n.feedAdd : l10n.feedEdit,
                      style: theme.textTheme.titleLarge,
                    ),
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
                      child: Text(
                        widget.initial == null
                            ? l10n.feedAdd
                            : l10n.logSaveChanges,
                      ),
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
