import 'package:flutter/material.dart';

class PdfSnackbar {
  static GlobalKey<NavigatorState>? navigatorKey;

  static void _show(String message, Color backgroundColor, IconData icon) {
    final context = navigatorKey?.currentContext;
    if (context == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  static void showSuccess(String message) =>
      _show(message, Colors.green.shade700, Icons.check_circle_outline);

  static void showError(String message) =>
      _show(message, Colors.red.shade700, Icons.error_outline);

  static void showInfo(String message) =>
      _show(message, Colors.blue.shade700, Icons.info_outline);
}
