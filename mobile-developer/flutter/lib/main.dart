import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'cubits/session_cubit.dart';
import 'screens/first_screen.dart';
import 'theme.dart';

void main() => runApp(const SuitmediaApp());

class SuitmediaApp extends StatelessWidget {
  const SuitmediaApp({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SessionCubit(),
    child: MaterialApp(
      title: 'Suitmedia Test',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const FirstScreen(),
    ),
  );
}
