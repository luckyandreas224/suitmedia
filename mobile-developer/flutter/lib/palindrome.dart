bool isPalindrome(String sentence) {
  final letters = sentence
      .toLowerCase()
      .replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '')
      .runes
      .toList();
  return letters.isNotEmpty &&
      String.fromCharCodes(letters) == String.fromCharCodes(letters.reversed);
}
