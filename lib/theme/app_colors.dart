import 'package:flutter/material.dart';

/// Premium color palette for the Kundali app.
/// Inspired by traditional Indian aesthetics with a modern, professional touch.
class AppColors {
  AppColors._();

  // Primary Colors - Antique Gold (traditional, spiritual)
  static const Color primary = Color(0xFFC17B24);
  static const Color primaryLight = Color(0xFFD4973E);
  static const Color primaryDark = Color(0xFF8B5A00);
  static const Color primarySurface = Color(0xFFFFF8E7);

  // Secondary Colors - Deep Burgundy (royal, premium)
  static const Color secondary = Color(0xFF7B2D3B);
  static const Color secondaryLight = Color(0xFF9E4A5A);
  static const Color secondaryDark = Color(0xFF5A1F2B);

  // Background Colors
  static const Color background = Color(0xFFFEFAF5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF8F4EF);

  // Text Colors
  static const Color textPrimary = Color(0xFF2D2A26);
  static const Color textSecondary = Color(0xFF6B6560);
  static const Color textTertiary = Color(0xFF9A948D);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Accent Colors
  static const Color success = Color(0xFF2E7D4F);
  static const Color successLight = Color(0xFFE8F5EC);
  static const Color error = Color(0xFFC62828);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color warning = Color(0xFFE65100);
  static const Color warningLight = Color(0xFFFFF3E0);
  static const Color info = Color(0xFF1565C0);
  static const Color infoLight = Color(0xFFE3F2FD);

  // Border Colors
  static const Color border = Color(0xFFE8E4DF);
  static const Color borderLight = Color(0xFFF2EEEA);
  static const Color borderDark = Color(0xFFD4CFC9);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryLight, primary, primaryDark],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD4A44C), Color(0xFFC17B24), Color(0xFFA86B1D)],
  );

  static const LinearGradient subtleGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFBF7), Color(0xFFFEFAF5)],
  );

  // Kundali Chart Colors (traditional - preserved)
  static const Color chartLine = Color(0xFFCC3300);
  static const Color chartBorder = Color(0xFFE67300);
  static const Color chartText = Color(0xFFCC3300);
  static const Color chartBackground = Color(0xFFFFF8E7);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF1A1816);
  static const Color darkSurface = Color(0xFF252220);
  static const Color darkSurfaceVariant = Color(0xFF2F2B28);
  static const Color darkTextPrimary = Color(0xFFF5F2EF);
  static const Color darkTextSecondary = Color(0xFFB5AFA8);
  static const Color darkTextTertiary = Color(0xFF7A746D);
  static const Color darkBorder = Color(0xFF3D3835);

  // Planet Colors (for visual distinction)
  static const Map<String, Color> planetColors = {
    'Sun': Color(0xFFFF6B00),
    'Moon': Color(0xFF7B8FCC),
    'Mars': Color(0xFFDC143C),
    'Mercury': Color(0xFF228B22),
    'Jupiter': Color(0xFFFFD700),
    'Venus': Color(0xFFFF69B4),
    'Saturn': Color(0xFF4B5563),
    'Rahu': Color(0xFF1E3A5F),
    'Ketu': Color(0xFF8B4513),
  };

  // Zodiac Element Colors
  static const Color fireElement = Color(0xFFE25822);
  static const Color earthElement = Color(0xFF6B8E23);
  static const Color airElement = Color(0xFF4682B4);
  static const Color waterElement = Color(0xFF3CB371);
}
