import 'package:flutter/material.dart';

/// Central dark theme for the app.
class AppTheme {
  AppTheme._();

  static const Color _bg = Color(0xFF0E1116);
  static const Color _surface = Color(0xFF171B22);
  static const Color _surfaceAlt = Color(0xFF1F242D);
  static const Color _primary = Color(0xFFFFD21E); // HuggingFace yellow
  static const Color _textPrimary = Color(0xFFF2F4F8);
  static const Color _textSecondary = Color(0xFF9AA4B2);

  static Color get background => _bg;
  static Color get surface => _surface;
  static Color get surfaceAlt => _surfaceAlt;
  static Color get textSecondary => _textSecondary;

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: _bg,
      colorScheme: const ColorScheme.dark(
        surface: _surface,
        primary: _primary,
        secondary: _primary,
        onPrimary: Colors.black,
        onSecondary: Colors.black,
        onSurface: _textPrimary,
      ),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: _primary.withValues(alpha: 0.18),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: _primary);
          }
          return const IconThemeData(color: _textSecondary);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(color: _primary, fontWeight: FontWeight.w600);
          }
          return const TextStyle(color: _textSecondary);
        }),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _bg,
        elevation: 0,
        centerTitle: false,
        foregroundColor: _textPrimary,
        titleTextStyle: TextStyle(
          color: _textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: _surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: _surfaceAlt,
        selectedColor: _primary,
        labelStyle: const TextStyle(color: _textPrimary),
        secondaryLabelStyle: const TextStyle(color: Colors.black),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      textTheme: base.textTheme.apply(
        bodyColor: _textPrimary,
        displayColor: _textPrimary,
      ),
      iconTheme: const IconThemeData(color: _textSecondary),
      dividerColor: _surfaceAlt,
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: _primary,
      ),
    );
  }
}
