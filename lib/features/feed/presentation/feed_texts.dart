import 'package:nurtory/core/format/app_formats.dart';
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

  String feedSide(FeedSide side) => switch (side) {
    FeedSide.left => feedSideLeft,
    FeedSide.right => feedSideRight,
    FeedSide.both => feedSideBoth,
  };
}
