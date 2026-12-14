import 'package:flutter_test/flutter_test.dart';
import 'package:nurtory/app/app.dart';

void main() {
  testWidgets('shows the app name on launch', (tester) async {
    await tester.pumpWidget(const NurtoryApp());

    expect(find.text('Nurtory'), findsOneWidget);
  });
}
