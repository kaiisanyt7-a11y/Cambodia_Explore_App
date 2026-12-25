import 'package:flutter/material.dart';

/// Colours taken from the visual guide: deep forest green, warm beige and gold.
class AppColors {
  static const green = Color(0xFF14532D);
  static const deepGreen = Color(0xFF14352A);
  static const gold = Color(0xFFC9962B);
  static const beige = Color(0xFFF6F1E7);
  static const paper = Color(0xFFFBF9F4);
}

class AppTheme {
  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness b) {
    final isLight = b == Brightness.light;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.green,
      brightness: b,
    ).copyWith(
      secondary: AppColors.gold,
      surface: isLight ? AppColors.paper : const Color(0xFF111A15),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: scheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isLight ? Colors.white : const Color(0xFF16221B),
        indicatorColor: AppColors.gold.withOpacity(0.28),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(fontWeight: FontWeight.w800, height: 1.2),
        titleLarge: TextStyle(fontWeight: FontWeight.w700),
        titleMedium: TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }

  /// Soft shadow used by cards.
  static List<BoxShadow> cardShadow(BuildContext context) => [
        BoxShadow(
          color: Colors.black.withOpacity(Theme.of(context).brightness == Brightness.light ? 0.08 : 0.35),
          blurRadius: 14,
          offset: const Offset(0, 6),
        ),
      ];
}
