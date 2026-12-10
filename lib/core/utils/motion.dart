import 'package:flutter/widgets.dart';

/// True when the visitor has asked for reduced motion in their OS settings.
bool prefersReducedMotion(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context);

/// [ms] milliseconds, or zero when reduced motion is requested.
Duration motionDuration(BuildContext context, int ms) =>
    prefersReducedMotion(context) ? Duration.zero : Duration(milliseconds: ms);
