import 'package:flutter_test/flutter_test.dart';
import 'package:suitmedia_test/palindrome.dart';

void main() {
  const cases = {
    'kasur rusak': true,
    'step on no pets': true,
    'put it up': true,
    'suitmedia': false,
    'Kasur Rusak': true,
    'A man, a plan, a canal: Panama': true,
    '?!': false,
  };
  cases.forEach((sentence, expected) {
    test('"$sentence" -> $expected', () {
      expect(isPalindrome(sentence), expected);
    });
  });
}
