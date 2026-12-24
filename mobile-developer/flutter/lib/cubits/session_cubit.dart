import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user.dart';

typedef Session = ({String name, User? selectedUser});

class SessionCubit extends Cubit<Session> {
  SessionCubit() : super((name: '', selectedUser: null));

  void start(String name) => emit((name: name, selectedUser: null));

  void selectUser(User user) => emit((name: state.name, selectedUser: user));
}
