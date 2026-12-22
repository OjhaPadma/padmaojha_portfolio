import 'package:material_ui/material_ui.dart';

import '../../core/theme/glass_theme.dart';

/// Page-wide ambient mesh that frosted surfaces blur against.
///
/// Fixed behind the scrolling content, so it is painted once and never
/// repaints while scrolling.
class GlassBackdrop extends StatelessWidget {
  const GlassBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    final glass = context.glass;

    return RepaintBoundary(
      child: CustomPaint(
        painter: _MeshPainter(
          base: glass.ambientBase,
          a: glass.meshA,
          b: glass.meshB,
          c: glass.meshC,
        ),
        size: Size.infinite,
      ),
    );
  }
}

class _MeshPainter extends CustomPainter {
  const _MeshPainter({
    required this.base,
    required this.a,
    required this.b,
    required this.c,
  });

  final Color base;
  final Color a;
  final Color b;
  final Color c;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.drawRect(Offset.zero & size, Paint()..color = base);

    final r = size.longestSide;
    _blob(canvas, Offset(size.width * 0.10, size.height * 0.12), r * 0.55, a);
    _blob(canvas, Offset(size.width * 0.92, size.height * 0.40), r * 0.50, b);
    _blob(canvas, Offset(size.width * 0.30, size.height * 0.95), r * 0.55, c);
  }

  void _blob(Canvas canvas, Offset center, double radius, Color color) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_MeshPainter old) =>
      old.base != base || old.a != a || old.b != b || old.c != c;
}
