import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user.dart';
import '../repositories/user_repository.dart';

enum UsersStatus { loading, success, failure }

class UsersState {
  const UsersState({
    this.status = UsersStatus.loading,
    this.users = const [],
    this.hasMore = false,
    this.loadMoreFailed = false,
  });

  final UsersStatus status;
  final List<User> users;
  final bool hasMore;
  final bool loadMoreFailed;
}

class UsersCubit extends Cubit<UsersState> {
  UsersCubit(this._repository) : super(const UsersState());

  final UserRepository _repository;
  int _page = 0;
  bool _loadingMore = false;

  int _refreshCount = 0;

  Future<void> refresh() async {
    final refreshCount = ++_refreshCount;
    _loadingMore = false;
    if (state.users.isEmpty) emit(const UsersState());
    try {
      final result = await _repository.fetchUsers(1);
      if (isClosed || refreshCount != _refreshCount) return;
      _page = 1;
      emit(
        UsersState(
          status: UsersStatus.success,
          users: result.users,
          hasMore: result.hasMore,
        ),
      );
    } catch (_) {
      if (isClosed || refreshCount != _refreshCount) return;
      emit(
        UsersState(
          status: UsersStatus.failure,
          users: state.users,
          hasMore: state.hasMore,
          loadMoreFailed: state.hasMore,
        ),
      );
    }
  }

  Future<void> loadMore() async {
    if (_loadingMore || !state.hasMore) return;
    _loadingMore = true;
    final refreshCount = _refreshCount;
    if (state.loadMoreFailed) _emitPage(state.users, hasMore: true);
    try {
      final result = await _repository.fetchUsers(_page + 1);
      if (isClosed || refreshCount != _refreshCount) return;
      _page++;
      _emitPage([...state.users, ...result.users], hasMore: result.hasMore);
    } catch (_) {
      if (isClosed || refreshCount != _refreshCount) return;
      _emitPage(state.users, hasMore: true, loadMoreFailed: true);
    }
    _loadingMore = false;
  }

  void _emitPage(
    List<User> users, {
    required bool hasMore,
    bool loadMoreFailed = false,
  }) => emit(
    UsersState(
      status: UsersStatus.success,
      users: users,
      hasMore: hasMore,
      loadMoreFailed: loadMoreFailed,
    ),
  );
}
