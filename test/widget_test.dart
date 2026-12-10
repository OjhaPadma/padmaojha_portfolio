import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:padmaojha_portfolio/core/theme/app_theme.dart';
import 'package:padmaojha_portfolio/data/models/project.dart';
import 'package:padmaojha_portfolio/data/portfolio_content.dart';
import 'package:padmaojha_portfolio/sections/hero_section.dart';
import 'package:padmaojha_portfolio/sections/projects_section.dart';
import 'package:padmaojha_portfolio/widgets/common/app_nav_bar.dart';

/// Sets the logical viewport width, with a pixel ratio of 1 so widths in
/// these tests match the breakpoints in AppBreakpoints.
void _setLogicalWidth(
  WidgetTester tester,
  double width, {
  double height = 900,
}) {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = Size(width, height);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Builds an [AppNavBar] with five section links, each with its own key.
Widget _navHarness({
  required int activeIndex,
  ValueChanged<GlobalKey>? onItemSelected,
  bool menuOpen = false,
}) {
  final items = [
    NavItem(label: 'Home', keyRef: GlobalKey()),
    NavItem(label: 'Skills', keyRef: GlobalKey()),
    NavItem(label: 'Projects', keyRef: GlobalKey()),
    NavItem(label: 'Experience', keyRef: GlobalKey()),
    NavItem(label: 'Contact', keyRef: GlobalKey()),
  ];
  return MaterialApp(
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    home: Scaffold(
      body: AppNavBar(
        items: items,
        activeIndex: activeIndex,
        menuOpen: menuOpen,
        onMenuToggle: () {},
        onItemSelected: onItemSelected ?? (_) {},
      ),
    ),
  );
}

/// Every semantics node the nav marks as selected.
Finder _selectedNavLink() {
  return find.byWidgetPredicate(
    (w) => w is Semantics && w.properties.selected == true,
  );
}

void main() {
  testWidgets('desktop nav shows all section links', (tester) async {
    _setLogicalWidth(tester, 1200);

    await tester.pumpWidget(_navHarness(activeIndex: 0));

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Skills'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('Experience'), findsOneWidget);
    expect(find.text('Contact'), findsOneWidget);
    expect(find.text('Padma Ojha'), findsOneWidget);
    expect(find.byTooltip('Open menu'), findsNothing);
  });

  testWidgets('nav marks only the section in view as selected', (tester) async {
    _setLogicalWidth(tester, 1200);

    await tester.pumpWidget(_navHarness(activeIndex: 2));
    await tester.pumpAndSettle();

    expect(_selectedNavLink(), findsOneWidget);
    expect(
      find.ancestor(of: find.text('Projects'), matching: _selectedNavLink()),
      findsOneWidget,
    );
    expect(
      find.ancestor(of: find.text('Skills'), matching: _selectedNavLink()),
      findsNothing,
    );
  });

  testWidgets('tapping a nav link reports its key', (tester) async {
    _setLogicalWidth(tester, 1200);

    GlobalKey? tapped;
    await tester.pumpWidget(
      _navHarness(activeIndex: 0, onItemSelected: (key) => tapped = key),
    );

    await tester.tap(find.text('Contact'));
    await tester.pump();

    expect(tapped, isNotNull);
  });

  testWidgets('tablet width uses the menu instead of inline links', (
    tester,
  ) async {
    _setLogicalWidth(tester, 800);

    await tester.pumpWidget(_navHarness(activeIndex: 0));

    expect(find.byTooltip('Open menu'), findsOneWidget);
    expect(find.text('Skills'), findsNothing);
  });

  testWidgets('open menu lists sections and marks the active one', (
    tester,
  ) async {
    _setLogicalWidth(tester, 390);

    await tester.pumpWidget(_navHarness(activeIndex: 1, menuOpen: true));
    await tester.pumpAndSettle();

    expect(find.text('Skills'), findsOneWidget);
    expect(
      find.ancestor(of: find.text('Skills'), matching: _selectedNavLink()),
      findsOneWidget,
    );
  });

  testWidgets('project card opens details dialog', (tester) async {
    const project = Project(
      name: 'Test App',
      tagline: 'A sample tagline',
      platformLabel: 'Flutter',
      description: 'Detailed description',
      tech: ['Dart', 'Flutter'],
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: ProjectCard(project: project)),
        ),
      ),
    );

    expect(find.text('Test App'), findsOneWidget);
    expect(find.text('A sample tagline'), findsOneWidget);

    await tester.tap(find.text('View details'));
    await tester.pumpAndSettle();

    expect(find.text('Detailed description'), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);
  });

  for (final width in [1200.0, 800.0, 390.0]) {
    testWidgets('hero lays out without overflow at $width px', (tester) async {
      _setLogicalWidth(tester, width);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: SingleChildScrollView(child: HeroSection(onContact: () {})),
          ),
        ),
      );
      // The ambient glow repeats forever, so pumpAndSettle would never return.
      // Pump past the longest stagger and count-up instead.
      await tester.pump(const Duration(seconds: 2));

      expect(tester.takeException(), isNull);
      expect(find.text(PortfolioContent.name), findsOneWidget);
      expect(find.text('Senior Flutter Engineer'), findsOneWidget);
      for (final item in PortfolioContent.heroHighlights) {
        expect(find.text(item.value), findsOneWidget);
      }
    });
  }
}
