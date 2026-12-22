import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Frosted-glass surface tokens: fill, hairline border, blur strength and
/// the ambient mesh painted behind every frosted surface.
///
/// Read with `context.glass`. Widgets never hardcode these values.
@immutable
class GlassTheme extends ThemeExtension<GlassTheme> {
  const GlassTheme({
    required this.fill,
    required this.borderColor,
    required this.blurSigma,
    required this.shadowColor,
    required this.ambientBase,
    required this.meshA,
    required this.meshB,
    required this.meshC,
  });

  /// Translucent panel fill.
  final Color fill;

  /// 1px hairline around every frosted surface.
  final Color borderColor;

  /// Gaussian blur sigma applied to the backdrop (both axes).
  final double blurSigma;

  /// Soft drop shadow under frosted cards.
  final Color shadowColor;

  /// Page colour under the ambient mesh.
  final Color ambientBase;

  /// Three mesh glows: top left, right, bottom.
  final Color meshA;
  final Color meshB;
  final Color meshC;

  static final light = GlassTheme(
    fill: AppColors.surface.withValues(alpha: 0.62),
    borderColor: AppColors.surface.withValues(alpha: 0.80),
    blurSigma: 16,
    shadowColor: AppColors.ink.withValues(alpha: 0.08),
    ambientBase: AppColors.canvas,
    meshA: AppColors.meshBlue.withValues(alpha: 0.42),
    meshB: AppColors.meshCyan.withValues(alpha: 0.38),
    meshC: AppColors.meshIndigo.withValues(alpha: 0.30),
  );

  static final dark = GlassTheme(
    fill: AppColors.slate.withValues(alpha: 0.42),
    borderColor: AppColors.inkText.withValues(alpha: 0.16),
    blurSigma: 20,
    shadowColor: AppColors.black.withValues(alpha: 0.36),
    ambientBase: AppColors.inkCanvas,
    meshA: AppColors.tealBright.withValues(alpha: 0.30),
    meshB: AppColors.meshViolet.withValues(alpha: 0.30),
    meshC: AppColors.meshSky.withValues(alpha: 0.22),
  );

  @override
  GlassTheme copyWith({
    Color? fill,
    Color? borderColor,
    double? blurSigma,
    Color? shadowColor,
    Color? ambientBase,
    Color? meshA,
    Color? meshB,
    Color? meshC,
  }) {
    return GlassTheme(
      fill: fill ?? this.fill,
      borderColor: borderColor ?? this.borderColor,
      blurSigma: blurSigma ?? this.blurSigma,
      shadowColor: shadowColor ?? this.shadowColor,
      ambientBase: ambientBase ?? this.ambientBase,
      meshA: meshA ?? this.meshA,
      meshB: meshB ?? this.meshB,
      meshC: meshC ?? this.meshC,
    );
  }

  @override
  GlassTheme lerp(ThemeExtension<GlassTheme>? other, double t) {
    if (other is! GlassTheme) return this;
    return GlassTheme(
      fill: Color.lerp(fill, other.fill, t)!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      blurSigma: lerpDouble(blurSigma, other.blurSigma, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      ambientBase: Color.lerp(ambientBase, other.ambientBase, t)!,
      meshA: Color.lerp(meshA, other.meshA, t)!,
      meshB: Color.lerp(meshB, other.meshB, t)!,
      meshC: Color.lerp(meshC, other.meshC, t)!,
    );
  }
}

extension GlassThemeContext on BuildContext {
  /// Falls back to the light glass tokens when no app theme is present, so
  /// widgets in bare test harnesses still build.
  GlassTheme get glass =>
      Theme.of(this).extension<GlassTheme>() ?? GlassTheme.light;
}
