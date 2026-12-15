import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:padmaojha_portfolio/widgets/animations/count_up_text.dart';
import 'package:padmaojha_portfolio/widgets/animations/scroll_reveal.dart';

/// Sets a 390×800 logical viewport with a pixel ratio of 1.
void _setViewport(WidgetTester tester) {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = const Size(390, 800);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// The fade transition owned by the ScrollReveal under test. Scoped so that
/// route transitions in MaterialApp are not picked up.
Finder _revealFade() => find.descendant(
  of: find.byType(ScrollReveal),
  matching: find.byType(FadeTransition),
);

double _opacity(WidgetTester tester) =>
    tester.widget<FadeTransition>(_revealFade()).opacity.value;

void main() {
  group('splitCountable', () {
    test('splits a number from its suffix', () {
      final parts = splitCountable('7 yrs');
      expect(parts, isNotNull);
      expect(parts!.number, 7);
      expect(parts.prefix, '');
      expect(parts.suffix, ' yrs');
    });

    test('keeps a prefix before the number', () {
      final parts = splitCountable('+12 stores');
      expect(parts!.prefix, '+');
      expect(parts.number, 12);
      expect(parts.suffix, ' stores');
    });

    test('returns null when there is no number', () {
      expect(splitCountable('Weekly'), isNull);
    });
  });

  testWidgets('scroll reveal shows content at once under reduced motion', (
    tester,
  ) async {
    _setViewport(tester);

    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(size: Size(390, 800), disableAnimations: true),
          child: Scaffold(
            body: SingleChildScrollView(
              child: SizedBox(
                height: 2000,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: ScrollReveal(child: Text('Hidden until seen')),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(_revealFade(), findsNothing);
    expect(find.text('Hidden until seen'), findsOneWidget);
  });

  testWidgets('scroll reveal stays hidden off-screen and plays once scrolled', (
    tester,
  ) async {
    _setViewport(tester);
    final controller = ScrollController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            controller: controller,
            child: const SizedBox(
              height: 2000,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: ScrollReveal(child: Text('Below the fold')),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(_opacity(tester), 0);

    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pumpAndSettle();

    expect(_opacity(tester), 1);
  });

  testWidgets('scroll reveal shows content that starts on screen', (
    tester,
  ) async {
    _setViewport(tester);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ScrollReveal(child: Text('Visible at load')),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(_opacity(tester), 1);
  });

  testWidgets('count up ends on the exact value', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: CountUpText(value: '7 yrs')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('7 yrs'), findsOneWidget);
  });

  testWidgets('count up leaves non-numeric values unchanged', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: CountUpText(value: 'Weekly')),
      ),
    );

    expect(find.text('Weekly'), findsOneWidget);
  });
}
