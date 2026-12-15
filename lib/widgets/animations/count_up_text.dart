import 'package:material_ui/material_ui.dart';

import '../../core/utils/motion.dart';

/// Splits a value such as "7 yrs" into a number, prefix and suffix.
/// Returns null when there is no number, such as "Weekly".
({int number, String prefix, String suffix})? splitCountable(String value) {
  final match = RegExp(r'^(\D*?)(\d+)(.*)$').firstMatch(value);
  if (match == null) return null;
  return (
    prefix: match.group(1)!,
    number: int.parse(match.group(2)!),
    suffix: match.group(3)!,
  );
}

/// Counts up from zero to a value like "7 yrs" when first built. Values
/// without a number, and reduced-motion requests, show the final text at once.
class CountUpText extends StatelessWidget {
  const CountUpText({
    super.key,
    required this.value,
    this.style,
    this.duration = const Duration(milliseconds: 900),
  });

  final String value;
  final TextStyle? style;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final parts = splitCountable(value);
    if (parts == null || prefersReducedMotion(context)) {
      return Text(value, style: style);
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: parts.number.toDouble()),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, progress, _) {
        return Text(
          '${parts.prefix}${progress.round()}${parts.suffix}',
          style: style,
        );
      },
    );
  }
}
