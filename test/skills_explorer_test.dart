import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:padmaojha_portfolio/core/theme/app_theme.dart';
import 'package:padmaojha_portfolio/data/portfolio_content.dart';
import 'package:padmaojha_portfolio/sections/skills_section.dart';

Widget _harness() {
  return MaterialApp(
    theme: AppTheme.light(),
    home: const Scaffold(body: SingleChildScrollView(child: SkillsSection())),
  );
}

void _setLogicalWidth(WidgetTester tester, double width) {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = Size(width, 4000);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  group('Project.usesTech', () {
    final coffeeWeb = PortfolioContent.projects.firstWhere(
      (p) => p.name == 'CoffeeWeb',
    );

    test('matches tags regardless of case and surrounding spaces', () {
      expect(coffeeWeb.usesTech('Supabase'), isTrue);
      expect(coffeeWeb.usesTech('supabase'), isTrue);
      expect(coffeeWeb.usesTech('  Firebase '), isTrue);
    });

    test('does not match tags the project does not list', () {
      expect(coffeeWeb.usesTech('Dart'), isFalse);
      expect(coffeeWeb.usesTech(''), isFalse);
    });
  });

  testWidgets('a skill used by projects lists them when selected', (
    tester,
  ) async {
    _setLogicalWidth(tester, 1200);
    await tester.pumpWidget(_harness());
    await tester.pumpAndSettle();

    expect(find.text('Projects using Supabase'), findsNothing);

    await tester.tap(find.text('Supabase'));
    await tester.pumpAndSettle();

    expect(find.text('Projects using Supabase'), findsOneWidget);
    expect(find.text('CoffeeWeb'), findsOneWidget);
    expect(find.text('Bhade Makaan'), findsOneWidget);
    expect(find.text('Expenz'), findsNothing);
  });

  testWidgets('selecting the same skill again closes the list', (tester) async {
    _setLogicalWidth(tester, 1200);
    await tester.pumpWidget(_harness());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Supabase'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supabase'));
    await tester.pumpAndSettle();

    expect(find.text('Projects using Supabase'), findsNothing);
  });

  testWidgets('the close button hides the list', (tester) async {
    _setLogicalWidth(tester, 1200);
    await tester.pumpWidget(_harness());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Firebase'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(find.text('Projects using Firebase'), findsNothing);
  });

  testWidgets('a skill with no project stays a plain, non-interactive chip', (
    tester,
  ) async {
    _setLogicalWidth(tester, 1200);
    await tester.pumpWidget(_harness());
    await tester.pumpAndSettle();

    expect(find.widgetWithText(ChoiceChip, 'Dart'), findsNothing);
    expect(find.widgetWithText(Chip, 'Dart'), findsOneWidget);
  });

  testWidgets('tapping a project in the list opens its case study', (
    tester,
  ) async {
    _setLogicalWidth(tester, 1200);
    await tester.pumpWidget(_harness());
    await tester.pumpAndSettle();

    await tester.tap(find.text('GetX'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CoffeeWeb'));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('Key features'), findsOneWidget);
  });
}
