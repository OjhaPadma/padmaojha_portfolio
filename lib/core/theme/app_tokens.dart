import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Semantic colours that change between light and dark themes.
///
/// Read them from widgets with `context.tokens`, never from [AppColors]
/// directly, so every section follows the active theme.
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.canvas,
    required this.surface,
    required this.surfaceAlt,
    required this.ink,
    required this.muted,
    required this.line,
    required this.chip,
    required this.chipText,
    required this.primary,
    required this.primaryText,
    required this.accent,
    required this.cardShadow,
    required this.footerBackground,
    required this.footerText,
    required this.onPrimary,
  });

  /// Page background behind sections.
  final Color canvas;

  /// Raised surfaces: section bands, nav bar, cards.
  final Color surface;

  /// Inset surfaces inside a band, such as the education card.
  final Color surfaceAlt;

  /// Primary text (headings, names).
  final Color ink;

  /// Secondary text (body copy).
  final Color muted;

  /// Hairlines and dividers.
  final Color line;

  /// Tag and chip background.
  final Color chip;

  /// Tag and chip text.
  final Color chipText;

  /// Brand colour for icons, buttons and rules.
  final Color primary;

  /// Brand colour for text links and sub-headings; readable on [surface].
  final Color primaryText;

  /// Warm accent used in gradients.
  final Color accent;

  /// Soft drop shadow for cards.
  final Color cardShadow;

  /// Footer band; always contrasts with [footerText].
  final Color footerBackground;
  final Color footerText;

  /// Foreground colour for filled primary buttons.
  final Color onPrimary;

  static const light = AppTokens(
    canvas: AppColors.canvas,
    surface: AppColors.surface,
    surfaceAlt: AppColors.canvas,
    ink: AppColors.ink,
    muted: AppColors.muted,
    line: AppColors.line,
    chip: AppColors.chip,
    chipText: AppColors.primaryDark,
    primary: AppColors.primary,
    primaryText: AppColors.primaryDark,
    accent: AppColors.accent,
    cardShadow: Color(0x140F172A),
    footerBackground: AppColors.ink,
    footerText: Colors.white,
    onPrimary: Colors.white,
  );

  static const dark = AppTokens(
    canvas: AppColors.inkCanvas,
    surface: AppColors.inkSurface,
    surfaceAlt: AppColors.inkRaised,
    ink: AppColors.inkText,
    muted: AppColors.inkMuted,
    line: AppColors.inkLine,
    chip: AppColors.inkChip,
    chipText: AppColors.tealSoft,
    primary: AppColors.tealBright,
    primaryText: AppColors.tealSoft,
    accent: AppColors.warmAccent,
    cardShadow: Color(0x66000000),
    footerBackground: AppColors.inkRaised,
    footerText: AppColors.inkText,
    onPrimary: AppColors.inkCanvas,
  );

  @override
  AppTokens copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceAlt,
    Color? ink,
    Color? muted,
    Color? line,
    Color? chip,
    Color? chipText,
    Color? primary,
    Color? primaryText,
    Color? accent,
    Color? cardShadow,
    Color? footerBackground,
    Color? footerText,
    Color? onPrimary,
  }) {
    return AppTokens(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      line: line ?? this.line,
      chip: chip ?? this.chip,
      chipText: chipText ?? this.chipText,
      primary: primary ?? this.primary,
      primaryText: primaryText ?? this.primaryText,
      accent: accent ?? this.accent,
      cardShadow: cardShadow ?? this.cardShadow,
      footerBackground: footerBackground ?? this.footerBackground,
      footerText: footerText ?? this.footerText,
      onPrimary: onPrimary ?? this.onPrimary,
    );
  }

  @override
  AppTokens lerp(ThemeExtension<AppTokens>? other, double t) {
    if (other is! AppTokens) return this;
    return AppTokens(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      line: Color.lerp(line, other.line, t)!,
      chip: Color.lerp(chip, other.chip, t)!,
      chipText: Color.lerp(chipText, other.chipText, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
      footerBackground: Color.lerp(
        footerBackground,
        other.footerBackground,
        t,
      )!,
      footerText: Color.lerp(footerText, other.footerText, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
    );
  }
}

extension AppTokensContext on BuildContext {
  /// Falls back to light tokens when no app theme is present, so widgets
  /// rendered in bare test harnesses still build.
  AppTokens get tokens =>
      Theme.of(this).extension<AppTokens>() ?? AppTokens.light;
}
