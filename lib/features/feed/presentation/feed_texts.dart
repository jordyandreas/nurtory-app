import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/core/time/summary_period.dart';
import 'package:nurtory/features/feed/domain/feed_entry.dart';
import 'package:nurtory/l10n/l10n.dart';

extension FeedTexts on AppLocalizations {
  String feedKind(FeedEntry entry) => switch (entry) {
    Nursing() => feedNursing,
    BottleFeed(milk: BottleMilk.breastMilk) => feedBreastMilk,
    BottleFeed(milk: BottleMilk.formula) => feedFormula,
  };

  /// `Left · 15 minutes` or `90 ml`. Empty when the server has no details.
  String feedDetails(FeedEntry entry, AppFormats formats) => switch (entry) {
    Nursing(:final side, :final minutes) => [
      if (side != null) feedSide(side),
      if (minutes != null) feedMinutes(formats.number(minutes)),
    ].join(' · '),
    BottleFeed(:final amountMl?) => feedAmount(formats.number(amountMl)),
    BottleFeed() => '',
  };

  /// What goes to WhatsApp, the same as in the web app:
  /// `Susu · 16:23` and `Sufor · 90 ml` below it.
  String feedShareText(FeedEntry entry, AppFormats formats) => [
    '$navFeed · ${formats.time(entry.loggedAt.toDateTime())}',
    [
      feedKind(entry),
      feedDetails(entry, formats),
    ].where((text) => text.isNotEmpty).join(' · '),
  ].join('\n');

  String feedSide(FeedSide side) => switch (side) {
    FeedSide.left => feedSideLeft,
    FeedSide.right => feedSideRight,
    FeedSide.both => feedSideBoth,
  };

  /// What the number of feeds in a summary counts, the same as in the web app:
  /// `minum hari ini` or `minum dalam 7 hari terakhir`.
  String feedCount(
    SummaryPeriod period, {
    required DateTime chosenDay,
    required DateTime today,
    required AppFormats formats,
  }) => switch (period) {
    ChosenDay() when chosenDay == today => feedCountToday,
    ChosenDay() => feedCountOnDay(formats.shortDate(chosenDay)),
    LastDays(:final count) => feedCountLastDays(count),
    DateSpan(:final from, :final to) => feedCountSpan(
      formats.dayMonth(from),
      formats.shortDate(to),
    ),
  };
}
