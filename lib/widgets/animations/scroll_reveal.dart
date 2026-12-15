import 'package:material_ui/material_ui.dart';

import '../../core/utils/motion.dart';

/// Fades and slides its child up the first time it scrolls into view.
///
/// The check runs when the nearest scrollable moves, and once after the first
/// frame, so content already on screen appears straight away. The reveal plays
/// once per widget. With reduced motion requested, the child is shown at once.
class ScrollReveal extends StatefulWidget {
  const ScrollReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
  });

  final Widget child;
  final Duration delay;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  static const _duration = Duration(milliseconds: 600);

  // Created in initState rather than lazily: under reduced motion the
  // controller is never otherwise touched, and dispose must not create it.
  late final AnimationController _controller;

  ScrollableState? _scrollable;
  ScrollPosition? _position;
  bool _revealed = false;
  bool _initialCheckScheduled = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _duration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final scrollable = Scrollable.maybeOf(context);
    final position = scrollable?.position;
    if (!identical(position, _position)) {
      _position?.removeListener(_check);
      _scrollable = scrollable;
      _position = position;
      _position?.addListener(_check);
    }

    if (!_initialCheckScheduled) {
      _initialCheckScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    _controller.dispose();
    super.dispose();
  }

  void _check() {
    if (_revealed || !mounted) return;

    final box = context.findRenderObject();
    final viewport = _scrollable?.context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    if (viewport is! RenderBox || !viewport.hasSize) return;

    final top = box.localToGlobal(Offset.zero, ancestor: viewport).dy;
    // Any visible part counts, so an element that can only be reached at the
    // very bottom of the page still reveals.
    final inView = top < viewport.size.height && top + box.size.height > 0;
    if (inView) _reveal();
  }

  void _reveal() {
    _revealed = true;
    _position?.removeListener(_check);
    if (widget.delay == Duration.zero) {
      _controller.forward();
      return;
    }
    Future<void>.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (prefersReducedMotion(context)) return widget.child;

    final curve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(curve),
        child: widget.child,
      ),
    );
  }
}
