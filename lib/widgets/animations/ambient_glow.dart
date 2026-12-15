import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/utils/motion.dart';

/// Two soft colour glows that drift slowly behind a section.
///
/// Painted with radial gradients in a single [CustomPainter] inside its own
/// repaint boundary, so only this layer is redrawn each frame. With reduced
/// motion requested, the glows are painted once and do not move.
class AmbientGlow extends StatefulWidget {
  const AmbientGlow({
    super.key,
    required this.primary,
    required this.secondary,
  });

  final Color primary;
  final Color secondary;

  @override
  State<AmbientGlow> createState() => _AmbientGlowState();
}

class _AmbientGlowState extends State<AmbientGlow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (prefersReducedMotion(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _GlowPainter(
          progress: _controller,
          primary: widget.primary,
          secondary: widget.secondary,
        ),
        size: Size.infinite,
      ),
    );
  }
}

class _GlowPainter extends CustomPainter {
  _GlowPainter({
    required this.progress,
    required this.primary,
    required this.secondary,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final Color primary;
  final Color secondary;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final angle = progress.value * 2 * math.pi;

    _glow(
      canvas,
      center: Offset(
        size.width * (0.22 + 0.05 * math.sin(angle)),
        size.height * (0.28 + 0.06 * math.cos(angle)),
      ),
      radius: size.shortestSide * 0.6,
      color: primary.withValues(alpha: 0.10),
    );
    _glow(
      canvas,
      center: Offset(
        size.width * (0.84 + 0.04 * math.cos(angle)),
        size.height * (0.74 + 0.05 * math.sin(angle * 0.7)),
      ),
      radius: size.shortestSide * 0.5,
      color: secondary.withValues(alpha: 0.07),
    );
  }

  void _glow(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color.withValues(alpha: 0)],
      ).createShader(rect);
    canvas.drawRect(rect, paint);
  }

  @override
  bool shouldRepaint(_GlowPainter oldDelegate) =>
      oldDelegate.primary != primary || oldDelegate.secondary != secondary;
}
