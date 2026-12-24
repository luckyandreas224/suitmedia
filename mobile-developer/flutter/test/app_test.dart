import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:suitmedia_test/main.dart';

void main() {
  group('first screen', () {
    testWidgets('shows the palindrome result in a dialog', (tester) async {
      await tester.pumpWidget(const SuitmediaApp());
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
      await tester.pumpWidget(const SuitmediaApp());
      await tester.enterText(find.byType(TextField).first, '   ');
      await tester.tap(find.text('CHECK'));
      await tester.tap(find.text('NEXT'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a sentence'), findsOneWidget);
      expect(find.text('Enter your name'), findsOneWidget);
      expect(find.text('Welcome'), findsNothing);
    });
  });

  testWidgets('second screen shows the name', (tester) async {
    await tester.pumpWidget(const SuitmediaApp());
    await tester.enterText(find.byType(TextField).first, ' John Doe ');
    await tester.tap(find.text('NEXT'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('John Doe'), findsOneWidget);
    expect(find.text('Selected User Name'), findsOneWidget);
  });
}
