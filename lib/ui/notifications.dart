import 'package:flutter/material.dart';

enum SnackBarType { success, alert, critical }

class AppSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    required SnackBarType type,
    IconData? customIcon,
  }) {
    Color backgroundColor;
    Color accentColor;
    IconData icon;

    switch (type) {
      case SnackBarType.success:
        backgroundColor = const Color(0xFFE8F5E9);
        accentColor = Colors.green[700]!;
        icon = customIcon ?? Icons.check_circle_rounded;
        break;
      case SnackBarType.alert:
        backgroundColor = const Color(0xFFFFF3E0);
        accentColor = Colors.orange[800]!;
        icon = customIcon ?? Icons.warning_rounded;
        break;
      case SnackBarType.critical:
        backgroundColor = const Color(0xFFFFEBEE);
        accentColor = Colors.red[700]!;
        icon = customIcon ?? Icons.error_rounded;
        break;
    }

    // On récupère la taille de l'écran pour ajuster la position
    final mediaQuery = MediaQuery.of(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 0,
        duration: const Duration(milliseconds: 3000),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        // --- LA MAGIE EST ICI ---
        margin: EdgeInsets.only(
          bottom:mediaQuery.size.height - 180, // Pousse le snackbar vers le haut
          left: 20,
          right: 20,
        ),
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: accentColor.withValues(alpha: 0.2)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: accentColor, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
