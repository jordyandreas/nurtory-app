import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/logs/bottle_presets.dart';
import 'package:nurtory/core/logs/log_time.dart';
import 'package:nurtory/core/time/clock.dart';
import 'package:nurtory/core/widgets/form_fields.dart';
import 'package:nurtory/core/widgets/log_form.dart';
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
  final saved = await showLogSheet<FeedEntry>(
    context,
    (_) => FeedForm(initial: initial),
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
void showFeedMessage(BuildContext context, String text, {FeedEntry? share}) =>
    showLogMessage(
      context,
      text,
      shareText: share == null
          ? null
          : context.l10n.feedShareText(share, context.formats),
    );

enum _Kind { breastMilk, nursing, formula }

class FeedForm extends ConsumerStatefulWidget {
  const new({this.initial, super.key});

  /// The feed to change. Null for a new one.
  final FeedEntry? initial;

  @override
  ConsumerState<FeedForm> createState() => _FeedFormState();
}

class _FeedFormState extends ConsumerState<FeedForm>
    with LogFormSaving<FeedForm> {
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
    if (entry == null || repository == null) return;
    await saveAndClose(entry, () => repository.save(entry));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LogFormFrame(
      title: widget.initial == null ? l10n.feedAdd : l10n.feedEdit,
      loggedAt: _loggedAt,
      onLoggedAtChanged: (value) => setState(() => _loggedAt = value),
      busy: busy,
      failed: failed,
      fieldChanges: Listenable.merge([_amount, _minutes]),
      canSave: () => _entry('') != null,
      onSave: _save,
      saveLabel: widget.initial == null ? l10n.feedAdd : l10n.logSaveChanges,
      fields: [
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
    );
  }
}
