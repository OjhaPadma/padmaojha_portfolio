import 'package:material_ui/material_ui.dart';

/// Holds the user's theme choice. Starts on [ThemeMode.system] so the site
/// follows the OS setting until the visitor picks one explicitly.
final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(
  ThemeMode.system,
);

/// Flips between light and dark, based on what is currently shown.
void toggleThemeMode(BuildContext context) {
  final isDark = switch (themeModeNotifier.value) {
    ThemeMode.dark => true,
    ThemeMode.light => false,
    ThemeMode.system =>
      MediaQuery.platformBrightnessOf(context) == Brightness.dark,
  };
  themeModeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
}
