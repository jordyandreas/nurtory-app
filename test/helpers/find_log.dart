import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/core/widgets/log_cards.dart';

/// A log in the history, such as `findLog('Sufor', '90 ml')`.
Finder findLog(String title, String details) => find.byWidgetPredicate(
  (widget) =>
      widget is LogCard && widget.title == title && widget.details == details,
  description: 'log "$title" with "$details"',
);
