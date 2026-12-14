import 'package:material_ui/material_ui.dart';

class NurtoryApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Nurtory',
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: Text('Nurtory'))),
    );
  }
}
