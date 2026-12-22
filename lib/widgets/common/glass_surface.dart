import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/glass_theme.dart';

/// A frosted-glass panel: translucent fill, 1px hairline border and a blurred
/// backdrop, all read from [GlassTheme].
///
/// Keep the number of blurred surfaces visible at once to six or fewer. Pass
/// `blur: false` for small, repeated items (chips, tiles): they keep the fill
/// and border but skip the costly [BackdropFilter].
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.borderRadius,
    this.padding,
    this.blur = true,
    this.elevated = true,
  });

  final Widget child;

  /// Defaults to [AppSpacing.radius].
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool blur;

  /// Draws the soft drop shadow beneath the panel.
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;
    final radius = borderRadius ?? BorderRadius.circular(AppSpacing.radius);

    Widget panel = DecoratedBox(
      decoration: BoxDecoration(
        color: glass.fill,
        borderRadius: radius,
        border: Border.all(color: glass.borderColor, width: 1),
      ),
      child: padding == null ? child : Padding(padding: padding!, child: child),
    );

    // Clip first, then blur, so the frost stays inside the rounded corners.
    panel = ClipRRect(
      borderRadius: radius,
      child: blur
          ? BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: glass.blurSigma,
                sigmaY: glass.blurSigma,
              ),
              child: panel,
            )
          : panel,
    );

    if (!elevated) return panel;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: glass.shadowColor,
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: panel,
    );
  }
}
