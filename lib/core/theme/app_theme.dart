import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_tokens.dart';
import 'glass_theme.dart';

/// Bundled font families (declared in pubspec.yaml under `flutter: fonts:`).
abstract final class AppFonts {
  static const display = 'Sora';
  static const body = 'Inter';
}

abstract final class AppTheme {
  static ThemeData light() =>
      _build(Brightness.light, AppTokens.light, GlassTheme.light);

  static ThemeData dark() =>
      _build(Brightness.dark, AppTokens.dark, GlassTheme.dark);

  static ThemeData _build(Brightness brightness, AppTokens t, GlassTheme g) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: t.primary,
      onPrimary: t.onPrimary,
      surface: t.surface,
      onSurface: t.ink,
      brightness: brightness,
    );

    // Material's default type scale, re-pointed at the bundled families.
    final base = Typography.material2021().englishLike.apply(
      fontFamily: AppFonts.body,
    );

    TextStyle display(TextStyle? style, {FontWeight? weight, double? spacing}) {
      return (style ?? const TextStyle()).copyWith(
        fontFamily: AppFonts.display,
        fontWeight: weight,
        letterSpacing: spacing,
        color: t.ink,
      );
    }

    final textTheme = base.copyWith(
      displaySmall: display(
        base.displaySmall,
        weight: FontWeight.w700,
        spacing: -0.8,
      ),
      headlineMedium: display(
        base.headlineMedium,
        weight: FontWeight.w600,
        spacing: -0.4,
      ),
      headlineSmall: display(base.headlineSmall, weight: FontWeight.w600),
      titleLarge: display(base.titleLarge, weight: FontWeight.w600),
      titleMedium: display(base.titleMedium, weight: FontWeight.w600),
      bodyLarge: base.bodyLarge?.copyWith(color: t.muted, height: 1.55),
      bodyMedium: base.bodyMedium?.copyWith(color: t.muted, height: 1.5),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: g.ambientBase,
      textTheme: textTheme,
      extensions: [t, g],
      appBarTheme: AppBarTheme(
        backgroundColor: g.fill,
        foregroundColor: t.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: AppFonts.display,
          fontWeight: FontWeight.w700,
          fontSize: 18,
          color: t.ink,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: t.chip,
        labelStyle: TextStyle(
          fontFamily: AppFonts.body,
          fontSize: 13,
          color: t.chipText,
          fontWeight: FontWeight.w500,
        ),
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: t.primary,
          foregroundColor: t.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: AppFonts.body,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: t.primaryText,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          side: BorderSide(color: t.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: AppFonts.body,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
