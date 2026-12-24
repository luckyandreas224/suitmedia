import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../cubits/session_cubit.dart';
import '../palindrome.dart';
import '../theme.dart';
import 'second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final _name = TextEditingController();
  final _sentence = TextEditingController();
  String? _nameError;
  String? _sentenceError;

  @override
  void dispose() {
    _name.dispose();
    _sentence.dispose();
    super.dispose();
  }

  void _check() {
    final sentence = _sentence.text.trim();
    setState(
      () => _sentenceError = sentence.isEmpty ? 'Enter a sentence' : null,
    );
    if (sentence.isEmpty) return;
    FocusScope.of(context).unfocus();
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(
          isPalindrome(sentence) ? 'isPalindrome' : 'not palindrome',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _next() {
    final name = _name.text.trim();
    setState(() => _nameError = name.isEmpty ? 'Enter your name' : null);
    if (name.isEmpty) return;
    FocusScope.of(context).unfocus();
    context.read<SessionCubit>().start(name);
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const SecondScreen()),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: AnnotatedRegion(
      value: SystemUiOverlayStyle.dark.copyWith(
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarContrastEnforced: false,
      ),
      child: Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Align(
            alignment: const Alignment(0, -0.13),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Column(
                children: [
                  Image.asset('assets/images/ic_photo.png', width: 116),
                  const SizedBox(height: 58),
                  _Field(
                    label: 'Name',
                    controller: _name,
                    error: _nameError,
                    action: TextInputAction.next,
                    onChanged: (_) => setState(() => _nameError = null),
                  ),
                  const SizedBox(height: 22),
                  _Field(
                    label: 'Palindrome',
                    controller: _sentence,
                    error: _sentenceError,
                    action: TextInputAction.done,
                    onChanged: (_) => setState(() => _sentenceError = null),
                  ),
                  const SizedBox(height: 45),
                  FilledButton(onPressed: _check, child: const Text('CHECK')),
                  const SizedBox(height: 15),
                  FilledButton(onPressed: _next, child: const Text('NEXT')),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.controller,
    required this.error,
    required this.action,
    required this.onChanged,
  });

  final String label;
  final TextEditingController controller;
  final String? error;
  final TextInputAction action;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide(color: borderColor, width: 0.5),
    );
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: action,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
      ),
      decoration: InputDecoration(
        hintText: label,
        hintStyle: const TextStyle(color: Color(0x5C686777)),
        errorText: error,
        errorStyle: const TextStyle(color: Colors.white, fontSize: 12),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        border: border,
        enabledBorder: border,
      ),
    );
  }
}
