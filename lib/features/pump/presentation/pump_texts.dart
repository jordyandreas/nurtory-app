import 'package:nurtory/core/format/app_formats.dart';
import 'package:nurtory/features/pump/domain/pump_entry.dart';
import 'package:nurtory/l10n/l10n.dart';

extension PumpTexts on AppLocalizations {
  /// What WhatsApp gets, laid out like the web app's text.
  String pumpShareText(PumpEntry entry, AppFormats formats) => [
    '$navPump · ${formats.time(entry.loggedAt.toDateTime())}',
    feedAmount('${entry.amountMl}'),
  ].join('\n');
}
