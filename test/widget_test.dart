import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:padmaojha_portfolio/core/theme/app_theme.dart';
import 'package:padmaojha_portfolio/data/models/project.dart';
import 'package:padmaojha_portfolio/data/portfolio_content.dart';
import 'package:padmaojha_portfolio/sections/hero_section.dart';
import 'package:padmaojha_portfolio/sections/project_case_study.dart';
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

    await tester.tap(find.text('Details'));
    await tester.pumpAndSettle();

    expect(find.text('Detailed description'), findsOneWidget);
    expect(find.byTooltip('Close'), findsOneWidget);
  });

  testWidgets('case study shows only sections that have content', (
    tester,
  ) async {
    _setLogicalWidth(tester, 1200);
    final coffee = PortfolioContent.projects.first;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => showProjectDetails(context, coffee),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('My role'), findsOneWidget);
    expect(find.text('Key features'), findsOneWidget);
    expect(find.text('Challenges'), findsOneWidget);
    expect(find.text('Outcome'), findsOneWidget);
    // CoffeeWeb has no problem statement or screenshots in the content.
    expect(find.text('Problem'), findsNothing);
    expect(find.text('Visuals'), findsNothing);
    // Its screenshots are still to be confirmed, so the note appears.
    expect(find.textContaining('To be confirmed: screenshots'), findsOneWidget);
    // Store listings and the GitHub case study are linked from the overview.
    expect(find.text('Google Play'), findsOneWidget);
    expect(find.text('App Store'), findsOneWidget);
    expect(find.text('Case study'), findsOneWidget);
  });

  testWidgets('overview-only project shows a flat technologies list', (
    tester,
  ) async {
    _setLogicalWidth(tester, 1200);
    const project = Project(
      name: 'Plain App',
      tagline: 'Tagline',
      platformLabel: 'Android',
      description: 'Overview only.',
      tech: ['Android', 'Java'],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => showProjectDetails(context, project),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('My role'), findsNothing);
    expect(find.text('Outcome'), findsNothing);
    expect(project.hasCaseStudy, isFalse);
  });

  testWidgets('screenshots section appears only when images are given', (
    tester,
  ) async {
    _setLogicalWidth(tester, 1200);
    const project = Project(
      name: 'Shots',
      tagline: 'Tagline',
      platformLabel: 'Flutter',
      description: 'Overview.',
      tech: ['Flutter'],
      screenshots: ['assets/images/profile.jpg'],
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => showProjectDetails(context, project),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Visuals'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w is Image && w.semanticLabel == 'Screenshot 1 of 1',
      ),
      findsOneWidget,
    );
  });

  testWidgets('planned project labels its features and notes what is open', (
    tester,
  ) async {
    _setLogicalWidth(tester, 1200);
    final planned = PortfolioContent.projects[1];

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => showProjectDetails(context, planned),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Problem'), findsOneWidget);
    expect(find.text('Audience'), findsOneWidget);
    expect(find.text('Tech stack'), findsOneWidget);
    expect(find.text('Planned MVP features'), findsOneWidget);
    expect(find.text('Outcome'), findsOneWidget);
    expect(find.textContaining('To be confirmed: my role'), findsOneWidget);
    expect(planned.status, 'In planning');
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
      // The role appears as the headline and again in the at-a-glance card.
      expect(find.text('Senior Flutter Engineer'), findsNWidgets(2));
      for (final item in PortfolioContent.heroHighlights) {
        expect(find.text(item.value), findsOneWidget);
      }

      expect(find.text(PortfolioContent.availability), findsOneWidget);
      expect(find.text('At a glance'), findsOneWidget);
      for (final item in PortfolioContent.atAGlance) {
        expect(find.text(item.label), findsOneWidget);
        expect(find.text(item.value), findsWidgets);
      }
    });
  }
}
