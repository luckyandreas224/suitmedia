import 'package:material_ui/material_ui.dart';

import 'screens/first_screen.dart';
import 'theme.dart';

void main() => runApp(const SuitmediaApp());

class SuitmediaApp extends StatelessWidget {
  const SuitmediaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Suitmedia Test',
    debugShowCheckedModeBanner: false,
    theme: appTheme,
    home: const FirstScreen(),
  );
}
