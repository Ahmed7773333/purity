import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> copyText(BuildContext context, String text) async {
  Clipboard.setData(ClipboardData(text: text));
  HapticFeedback.vibrate();
  final scaffold = ScaffoldMessenger.of(context);
  scaffold.showSnackBar(
    SnackBar(
      content: const Text('تم نسخ النص'),
      action: SnackBarAction(
          label: 'حسناً', onPressed: scaffold.hideCurrentSnackBar),
    ),
  );
  await Future.delayed(const Duration(seconds: 2));
  scaffold.clearSnackBars();
}