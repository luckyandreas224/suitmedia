import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suitmedia_test/cubits/users_cubit.dart';
import 'package:suitmedia_test/main.dart';
import 'package:suitmedia_test/repositories/user_repository.dart';

http.Response usersPage(http.Request request, {int total = 12}) {
  final page = int.parse(request.url.queryParameters['page']!);
  final perPage = int.parse(request.url.queryParameters['per_page']!);
  return http.Response(
    jsonEncode({
      'total_pages': (total / perPage).ceil(),
      'data': [
        for (var i = (page - 1) * perPage + 1; i <= page * perPage; i++)
          if (i <= total)
            {
              'email': 'user$i@reqres.in',
              'first_name': 'First$i',
              'last_name': 'Last$i',
              'avatar': 'https://reqres.in/img/faces/$i-image.jpg',
            },
      ],
    }),
    200,
  );
}

UserRepository repository(MockClientHandler handler) =>
    UserRepository(client: MockClient(handler));

Future<void> openThirdScreen(WidgetTester tester, MockClientHandler api) async {
  await tester.pumpWidget(SuitmediaApp(repository: repository(api)));
  await tester.enterText(find.byType(TextField).first, 'John Doe');
  await tester.tap(find.text('NEXT'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Choose a User'));
  await tester.pumpAndSettle();
}

void main() {
  group('first screen', () {
    testWidgets('shows the palindrome result in a dialog', (tester) async {
      await tester.pumpWidget(
        SuitmediaApp(repository: repository((r) async => usersPage(r))),
      );
      for (final (sentence, message) in [
        ('kasur rusak', 'isPalindrome'),
        ('suitmedia', 'not palindrome'),
      ]) {
        await tester.enterText(find.byType(TextField).last, sentence);
        await tester.tap(find.text('CHECK'));
        await tester.pumpAndSettle();
        expect(find.text(message), findsOneWidget);
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();
      }
    });

    testWidgets('rejects blank input', (tester) async {
      await tester.pumpWidget(
        SuitmediaApp(repository: repository((r) async => usersPage(r))),
      );
      await tester.enterText(find.byType(TextField).first, '   ');
      await tester.tap(find.text('CHECK'));
      await tester.tap(find.text('NEXT'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a sentence'), findsOneWidget);
      expect(find.text('Enter your name'), findsOneWidget);
      expect(find.text('Welcome'), findsNothing);
    });
  });

  group('third screen', () {
    testWidgets('loads page two and updates the same second screen', (
      tester,
    ) async {
      final pages = <String?>[];
      await openThirdScreen(tester, (request) async {
        pages.add(request.url.queryParameters['page']);
        expect(request.headers, contains('x-api-key'));
        return usersPage(request);
      });
      await tester.scrollUntilVisible(
        find.text('First12 Last12'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(pages, ['1', '2']);

      await tester.ensureVisible(find.text('First12 Last12'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('First12 Last12'));
      await tester.pumpAndSettle();
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('First12 Last12'), findsOneWidget);
      expect(find.text('Selected User Name'), findsNothing);

      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('CHECK'), findsOneWidget);
    });

    testWidgets('keeps the last user above the navigation bar', (tester) async {
      tester.view.padding = const FakeViewPadding(bottom: 150);
      addTearDown(tester.view.reset);
      await openThirdScreen(tester, (r) async => usersPage(r));
      for (var i = 0; i < 2; i++) {
        await tester.fling(find.byType(ListView), const Offset(0, -2000), 5000);
        await tester.pumpAndSettle();
      }
      final screenHeight = tester.getSize(find.byType(ListView)).height;
      final listTop = tester.getTopLeft(find.byType(ListView)).dy;
      expect(
        tester.getBottomLeft(find.text('USER12@REQRES.IN')).dy,
        lessThan(listTop + screenHeight - 150 / tester.view.devicePixelRatio),
      );
    });

    testWidgets('pull to refresh asks for page one again', (tester) async {
      var firstPageCalls = 0;
      await openThirdScreen(tester, (request) async {
        if (request.url.queryParameters['page'] == '1') firstPageCalls++;
        return usersPage(request);
      });
      await tester.fling(find.text('First1 Last1'), const Offset(0, 400), 1000);
      await tester.pumpAndSettle();
      expect(firstPageCalls, 2);
    });

    testWidgets('still loads page two after a refresh interrupts it', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1200, 4000);
      addTearDown(tester.view.reset);
      var pageTwoCalls = 0;
      await tester.pumpWidget(
        SuitmediaApp(
          repository: repository((r) async {
            if (r.url.queryParameters['page'] == '2' && ++pageTwoCalls == 1) {
              return Completer<http.Response>().future;
            }
            return usersPage(r);
          }),
        ),
      );
      await tester.enterText(find.byType(TextField).first, 'John Doe');
      await tester.tap(find.text('NEXT'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Choose a User'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(pageTwoCalls, 1);
      await tester.fling(find.text('First1 Last1'), const Offset(0, 400), 1000);
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      expect(pageTwoCalls, 2);
      await tester.pump(const Duration(seconds: 15));
    });

    testWidgets('shows the empty state', (tester) async {
      await openThirdScreen(tester, (r) async => usersPage(r, total: 0));
      expect(find.text('No users found'), findsOneWidget);
    });

    testWidgets('shows an error and recovers on retry', (tester) async {
      var online = false;
      await openThirdScreen(
        tester,
        (r) async => online ? usersPage(r) : http.Response('', 500),
      );
      expect(find.text('Could not load users'), findsOneWidget);
      online = true;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('First1 Last1'), findsOneWidget);
    });
  });

  group('UsersCubit', () {
    test('keeps the list when the next page fails, then retries', () async {
      var online = true;
      final cubit = UsersCubit(
        repository((r) async => online ? usersPage(r) : http.Response('', 500)),
      );
      await cubit.refresh();
      online = false;
      await cubit.loadMore();
      expect(cubit.state.users, hasLength(10));
      expect(cubit.state.loadMoreFailed, isTrue);
      online = true;
      await cubit.loadMore();
      expect(cubit.state.users, hasLength(12));
      expect(cubit.state.hasMore, isFalse);
    });

    test('drops a next page that arrives after a refresh', () async {
      final slow = Completer<void>();
      final cubit = UsersCubit(
        repository((r) async {
          if (r.url.queryParameters['page'] == '2') await slow.future;
          return usersPage(r);
        }),
      );
      await cubit.refresh();
      final loadMore = cubit.loadMore();
      await cubit.refresh();
      slow.complete();
      await loadMore;
      expect(cubit.state.users, hasLength(10));
    });
  });
}
