import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/app/theme/app_colors.dart';
import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/widgets/app_icon.dart';
import 'package:nurtory/core/widgets/empty_state.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/features/feed/feed_providers.dart';
import 'package:nurtory/features/feed/presentation/feed_form.dart';
import 'package:nurtory/l10n/l10n.dart';

class FeedScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    Widget message(String text) => EmptyState(
      icon: AppIcons.feed,
      tone: context.appColors.feed,
      message: text,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navFeed)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.feedAdd,
        onPressed: () => showFeedForm(context),
        child: const Icon(Icons.add),
      ),
      body: switch (ref.watch(feedEntriesProvider)) {
        AsyncValue(value: final entries?) when entries.isEmpty => message(
          l10n.feedEmpty,
        ),
        AsyncValue(value: final entries?) => ListView.builder(
          // Keeps the last feed clear of the button.
          padding: const EdgeInsets.only(bottom: 88),
          itemCount: entries.length,
          itemBuilder: (_, index) => _FeedTile(entries[index]),
        ),
        AsyncError() => message(l10n.feedLoadError),
        // Reading from the phone takes a moment, too short for a spinner.
        _ => const SizedBox.shrink(),
      },
    );
  }
}

class _FeedTile extends StatelessWidget {
  const new(this.entry);

  final FeedEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = context.formats;
    final loggedAt = entry.loggedAt.toDateTime();

    final (kind, details) = switch (entry) {
      Nursing(:final side, :final minutes) => (
        l10n.feedNursing,
        [
          switch (side) {
            FeedSide.left => l10n.feedSideLeft,
            FeedSide.right => l10n.feedSideRight,
            FeedSide.both => l10n.feedSideBoth,
            null => null,
          },
          if (minutes != null) l10n.feedMinutes(formats.number(minutes)),
        ],
      ),
      BottleFeed(:final milk, :final amountMl) => (
        switch (milk) {
          BottleMilk.breastMilk => l10n.feedBreastMilk,
          BottleMilk.formula => l10n.feedFormula,
        },
        [if (amountMl != null) l10n.feedAmount(formats.number(amountMl))],
      ),
    };

    return ListTile(
      title: Text([kind, ...details.nonNulls].join(' · ')),
      subtitle: Text('${formats.date(loggedAt)}, ${formats.time(loggedAt)}'),
    );
  }
}
