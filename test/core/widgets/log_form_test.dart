import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nurtory/core/widgets/log_form.dart';

void main() {
  testWidgets('a second save while one runs writes nothing', (tester) async {
    final key = GlobalKey<_SavingState>();
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(navigatorKey: navigator, home: const SizedBox()),
    );
    navigator.currentState!.push(
      MaterialPageRoute<void>(builder: (_) => _Saving(key: key)),
    );
    await tester.pumpAndSettle();
    final write = Completer<void>();
    var writes = 0;

    unawaited(
      key.currentState!.saveAndClose('a', () {
        writes++;
        return write.future;
      }),
    );
    unawaited(
      key.currentState!.saveAndClose('a', () async {
        writes++;
      }),
    );
    await tester.pump();

    expect(writes, 1);
    expect(key.currentState!.busy, isTrue);
    write.complete();
    await tester.pumpAndSettle();
    expect(find.byType(_Saving), findsNothing);
  });
}

class _Saving extends StatefulWidget {
  const new({super.key});

  @override
  State<_Saving> createState() => _SavingState();
}

class _SavingState extends State<_Saving> with LogFormSaving<_Saving> {
  @override
  Widget build(BuildContext context) => const SizedBox();
}
