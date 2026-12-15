import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

part 'whatsapp.g.dart';

/// Opens WhatsApp with [text] ready to send to a chat of the user's choice.
/// False when nothing could open it.
typedef ShareOnWhatsApp = Future<bool> Function(String text);

@riverpod
ShareOnWhatsApp shareOnWhatsApp(Ref ref) => (text) async {
  // The same link as the web app. It opens the app when it is installed,
  // and the website otherwise.
  final link = Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}');
  try {
    return await launchUrl(link, mode: LaunchMode.externalApplication);
  } on Exception {
    return false;
  }
};
