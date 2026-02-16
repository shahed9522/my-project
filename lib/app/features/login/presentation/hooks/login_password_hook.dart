import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useLoginPassword({required WidgetRef ref, String? initialText}) =>
    use(_LoginPasswordHook(ref: ref, initialText: initialText));

class _LoginPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String? initialText;

  const _LoginPasswordHook({required this.ref, this.initialText});

  @override
  HookState<TextEditingController, _LoginPasswordHook> createState() => _LoginPasswordHookState();
}

class _LoginPasswordHookState extends HookState<TextEditingController, _LoginPasswordHook> {
  late TextEditingController textEditingController;

  @override
  @override
  void initHook() {
    super.initHook();
    textEditingController = TextEditingController(text: hook.initialText);
    textEditingController.addListener(listener);
  }

  @override
  TextEditingController build(BuildContext context) {
    return textEditingController;
  }

  @override
  void didUpdateHook(_LoginPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    textEditingController.removeListener(listener);
    super.dispose();
    textEditingController.dispose();
  }

  void listener() {}
}
