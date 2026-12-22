import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/theme/app_tokens.dart';
import '../../core/theme/glass_theme.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/utils/motion.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_content.dart';

class NavItem {
  const NavItem({required this.label, required this.keyRef});

  final String label;
  final GlobalKey keyRef;
}

class AppNavBar extends StatelessWidget {
  const AppNavBar({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.onItemSelected,
    required this.menuOpen,
    required this.onMenuToggle,
  });

  final List<NavItem> items;

  /// Index into [items] of the section currently in view, or -1 for none.
  final int activeIndex;
  final ValueChanged<GlobalKey> onItemSelected;
  final bool menuOpen;
  final VoidCallback onMenuToggle;

  @override
  Widget build(BuildContext context) {
    // Links move into the menu below the desktop breakpoint, so the tablet
    // range does not crowd the bar.
    final useMenu = Responsive.of(context) != AppSizeClass.desktop;

    final glass = context.glass;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: glass.blurSigma,
          sigmaY: glass.blurSigma,
        ),
        child: Material(
          color: glass.fill,
          elevation: 0,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: glass.borderColor, width: 1),
              ),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            child: SafeArea(
              bottom: false,
              child: useMenu ? _MenuBar(this) : _DesktopBar(this),
            ),
          ),
        ),
      ),
    );
  }
}

class _DesktopBar extends StatelessWidget {
  const _DesktopBar(this.parent);

  final AppNavBar parent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          PortfolioContent.name,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const Spacer(),
        for (var i = 0; i < parent.items.length; i++)
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.xs),
            child: _NavLink(
              label: parent.items[i].label,
              active: i == parent.activeIndex,
              onTap: () => parent.onItemSelected(parent.items[i].keyRef),
            ),
          ),
        const SizedBox(width: AppSpacing.sm),
        const _ThemeToggle(),
      ],
    );
  }
}

/// A text link with an animated underline that shows the section in view.
class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      selected: active,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: [
              Text(
                label,
                style: textTheme.bodyMedium?.copyWith(
                  color: active ? tokens.primaryText : tokens.ink,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              Positioned(
                left: 12,
                right: 12,
                bottom: -6,
                child: AnimatedScale(
                  scale: active ? 1 : 0,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      color: tokens.primary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  const _ThemeToggle();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, mode, _) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return IconButton(
          tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
          onPressed: () => toggleThemeMode(context),
          icon: Icon(
            isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          ),
        );
      },
    );
  }
}

/// Compact bar for tablet and mobile: name, theme toggle and a menu button.
/// The menu lists every section and marks the one in view.
class _MenuBar extends StatelessWidget {
  const _MenuBar(this.parent);

  final AppNavBar parent;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          children: [
            Text(
              PortfolioContent.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            const _ThemeToggle(),
            IconButton(
              tooltip: parent.menuOpen ? 'Close menu' : 'Open menu',
              onPressed: parent.onMenuToggle,
              icon: Icon(parent.menuOpen ? Icons.close : Icons.menu),
            ),
          ],
        ),
        AnimatedSize(
          duration: motionDuration(context, 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: parent.menuOpen
              ? Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < parent.items.length; i++)
                        Semantics(
                          button: true,
                          selected: i == parent.activeIndex,
                          child: TextButton(
                            onPressed: () =>
                                parent.onItemSelected(parent.items[i].keyRef),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                parent.items[i].label,
                                style: textTheme.bodyLarge?.copyWith(
                                  fontWeight: i == parent.activeIndex
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: i == parent.activeIndex
                                      ? tokens.primaryText
                                      : tokens.ink,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
