import 'package:flutter/material.dart';

/// Central color palette for the entire app.
/// Change values here to restyle everything at once.
abstract final class AppColors {
  // Backgrounds
  static const Color background = Color(0xFF0A0A14);
  static const Color surface = Color(0xFF14142A);
  static const Color surfaceElevated = Color(0xFF1E1E3A);

  // Borders
  static const Color borderSubtle = Color(0xFF1E1E3A);
  static const Color border = Color(0xFF2A2A50);
  static const Color borderBright = Color(0xFF3A3A60);

  // Accent
  static const Color primary = Color(0xFF6F5AFA);
  static const Color secondary = Color(0xFF00D4FF);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9090B0);
  static const Color textMuted = Color(0xFF5A5A80);
  static const Color textDisabled = Color(0xFF3A3A60);
}
