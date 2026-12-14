import 'package:flutter_test/flutter_test.dart';

import 'helpers/pump_app.dart';

void main() {
  setUp(resetPreferences);

  testWidgets('shows the app name on launch', (tester) async {
    await pumpApp(tester);

    expect(find.text('Nurtory'), findsOneWidget);
  });
}
