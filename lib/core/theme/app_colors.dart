import 'package:material_ui/material_ui.dart';

/// Raw brand and palette values. Widgets should use `context.tokens`
/// (see app_tokens.dart), which resolves these per theme.
abstract final class AppColors {
  // Brand
  static const primary = Color(0xFF0F766E);
  static const primaryDark = Color(0xFF115E59);
  static const accent = Color(0xFFB45309);

  // Light neutrals
  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF475569);
  static const line = Color(0xFFE2E8F0);
  static const canvas = Color(0xFFF8FAFC);
  static const surface = Color(0xFFFFFFFF);
  static const chip = Color(0xFFECFDF5);

  // Dark neutrals (deep ink, not pure black, to keep the brand feel)
  static const inkCanvas = Color(0xFF0B1220);
  static const inkSurface = Color(0xFF111A2B);
  static const inkRaised = Color(0xFF17223A);
  static const inkLine = Color(0xFF243247);
  static const inkText = Color(0xFFF8FAFC);
  static const inkMuted = Color(0xFF94A3B8);
  static const inkChip = Color(0xFF12302D);

  // Glass: slate panel base and the colours of the ambient mesh
  static const slate = Color(0xFF1E293B);
  static const black = Color(0xFF000000);
  static const meshAmber = Color(0xFFFBBF24);
  static const meshSky = Color(0xFF38BDF8);
  static const meshViolet = Color(0xFF8B5CF6);

  // Teal lifted for contrast on dark surfaces
  static const tealBright = Color(0xFF2DD4BF);
  static const tealSoft = Color(0xFF5EEAD4);
}
