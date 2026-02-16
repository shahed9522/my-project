import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useLoginEmail({required WidgetRef ref, String? initialText}) =>
    use(_LoginEmailHook(ref: ref, initialText: initialText));

class _LoginEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String? initialText;

  const _LoginEmailHook({required this.ref, this.initialText});

  @override
  HookState<TextEditingController, _LoginEmailHook> createState() =>
      _LoginEmailHookState();
}

class _LoginEmailHookState extends HookState<TextEditingController, _LoginEmailHook> {
  late final TextEditingController textEditingController;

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
  void dispose() {
    textEditingController.removeListener(listener);
    super.dispose();
    textEditingController.dispose();
  }

  void listener() {}
}
