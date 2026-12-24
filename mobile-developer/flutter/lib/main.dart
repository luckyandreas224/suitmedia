import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'cubits/session_cubit.dart';
import 'repositories/user_repository.dart';
import 'screens/first_screen.dart';
import 'theme.dart';

void main() => runApp(SuitmediaApp(repository: UserRepository()));

class SuitmediaApp extends StatelessWidget {
  const SuitmediaApp({super.key, required this.repository});

  final UserRepository repository;

  @override
  Widget build(BuildContext context) => RepositoryProvider.value(
    value: repository,
    child: BlocProvider(
      create: (_) => SessionCubit(),
      child: MaterialApp(
        title: 'Suitmedia Test',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const FirstScreen(),
      ),
    ),
  );
}
