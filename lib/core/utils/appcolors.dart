import 'package:flutter/material.dart';

class AppColors {
  // Primary Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF22BC66), Color(0xFF1A9951)],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF5F9F7), Color(0xFFFFFFFF)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFF8FBF9)],
    stops: [0.0, 1.0],
  );

  static const LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0x40FFFFFF), // 25% white
      Color(0x1AFFFFFF), // 10% white
    ],
  );

  // Accent Gradients
  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF22BC66), Color(0xFF2DD47F)],
  );

  static const LinearGradient errorGradient = LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFFEE5A6F)],
  );

  static const LinearGradient warningGradient = LinearGradient(
    colors: [Color(0xFFFFB347), Color(0xFFFFCC33)],
  );

  static const LinearGradient infoGradient = LinearGradient(
    colors: [Color(0xFF4DA6FF), Color(0xFF3D8BFD)],
  );

  // Primary Colors
  static const Color primary = Color(0xFF22BC66);
  static const Color primaryDark = Color(0xFF1A9951);
  static const Color primaryLight = Color(0xFF4CD98C);

  // Neutral Colors
  static const Color background = Color(0xFFFBFCFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF8F9FA);
  static const Color textPrimary = Color(0xFF1A1D1E);
  static const Color textSecondary = Color(0xFF8391A1);
  static const Color border = Color(0xFFE8ECF4);

  // Semantic Colors
  static const Color error = Color(0xFFFF6B6B);
  static const Color warning = Color(0xFFFFB347);
  static const Color success = Color(0xFF22BC66);
  static const Color info = Color(0xFF4DA6FF);

  // Glass Effect Colors
  static const Color glassSurface = Color(0x40FFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color glassShade = Color(0x0D000000);

  // Severity Colors
  static const Color severityCritical = Color(0xFFFF6B6B);
  static const Color severityHigh = Color(0xFFFF9F43);
  static const Color severityMedium = Color(0xFFFFB347);
  static const Color severityLow = Color(0xFF4DA6FF);
  static const Color severityInfo = Color(0xFF22BC66);

  // Shadow Definitions
  static List<BoxShadow> get glassmorphShadow => [
        const BoxShadow(
          color: Color(0x0A000000),
          blurRadius: 20,
          offset: Offset(0, 4),
        ),
        const BoxShadow(
          color: Color(0x05000000),
          blurRadius: 40,
          offset: Offset(0, 10),
        ),
      ];

  static List<BoxShadow> get cardShadow => [
        const BoxShadow(
          color: Color(0x08000000),
          blurRadius: 16,
          offset: Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get elevatedShadow => [
        const BoxShadow(
          color: Color(0x10000000),
          blurRadius: 24,
          offset: Offset(0, 8),
        ),
      ];
}