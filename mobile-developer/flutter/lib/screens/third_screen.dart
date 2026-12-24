import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubits/session_cubit.dart';
import '../cubits/users_cubit.dart';
import '../models/user.dart';
import '../repositories/user_repository.dart';
import '../theme.dart';
import '../widgets/back_app_bar.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => UsersCubit(context.read<UserRepository>())..refresh(),
    child: Scaffold(
      appBar: backAppBar(context, 'Third Screen'),
      body: BlocConsumer<UsersCubit, UsersState>(
        listenWhen: (_, state) =>
            state.status == UsersStatus.failure && state.users.isNotEmpty,
        listener: (context, _) => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not refresh users')),
        ),
        builder: (context, state) => RefreshIndicator(
          onRefresh: context.read<UsersCubit>().refresh,
          child: state.users.isEmpty
              ? _Placeholder(status: state.status)
              : _UserList(state: state),
        ),
      ),
    ),
  );
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.status});

  final UsersStatus status;

  @override
  Widget build(BuildContext context) => CustomScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: switch (status) {
            UsersStatus.loading => const CircularProgressIndicator(),
            UsersStatus.success => const Text('No users found'),
            UsersStatus.failure => _Retry(
              message: 'Could not load users',
              onRetry: context.read<UsersCubit>().refresh,
            ),
          },
        ),
      ),
    ],
  );
}

class _UserList extends StatelessWidget {
  const _UserList({required this.state});

  final UsersState state;

  @override
  Widget build(BuildContext context) => ListView.builder(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: const EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 15,
    ).add(EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom)),
    itemCount: state.users.length + (state.hasMore ? 1 : 0),
    itemBuilder: (context, index) {
      if (index < state.users.length) return _UserTile(state.users[index]);
      if (state.loadMoreFailed) {
        return _Retry(
          message: 'Could not load more users',
          onRetry: context.read<UsersCubit>().loadMore,
        );
      }
      return _NextPageLoader(key: ObjectKey(state.users));
    },
  );
}

class _NextPageLoader extends StatefulWidget {
  const _NextPageLoader({super.key});

  @override
  State<_NextPageLoader> createState() => _NextPageLoaderState();
}

class _NextPageLoaderState extends State<_NextPageLoader> {
  @override
  void initState() {
    super.initState();
    context.read<UsersCubit>().loadMore();
  }

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(16),
    child: Center(child: CircularProgressIndicator()),
  );
}

class _UserTile extends StatelessWidget {
  const _UserTile(this.user);

  final User user;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () {
      context.read<SessionCubit>().selectUser(user);
      Navigator.pop(context);
    },
    child: Container(
      constraints: const BoxConstraints(minHeight: 80),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: borderColor, width: 0.5)),
      ),
      child: Row(
        children: [
          ClipOval(
            child: Image.network(
              user.avatar,
              width: 49,
              height: 49,
              fit: BoxFit.cover,
              excludeFromSemantics: true,
              errorBuilder: (_, _, _) => const ColoredBox(
                color: borderColor,
                child: SizedBox.square(
                  dimension: 49,
                  child: Icon(Icons.person, color: secondaryTextColor),
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.fullName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  user.email.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: secondaryTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _Retry extends StatelessWidget {
  const _Retry({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(message),
      TextButton(onPressed: onRetry, child: const Text('Try again')),
    ],
  );
}
