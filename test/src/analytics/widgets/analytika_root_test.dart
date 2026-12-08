// Copyright (C) 2026 Fiber
//
// All rights reserved. This script, including its code and logic, is the
// exclusive property of Fiber. Redistribution, reproduction,
// or modification of any part of this script is strictly prohibited
// without prior written permission from Fiber.
//
// Conditions of use:
// - The code may not be copied, duplicated, or used, in whole or in part,
//   for any purpose without explicit authorization.
// - Redistribution of this code, with or without modification, is not
//   permitted unless expressly agreed upon by Fiber.
// - The name "Fiber" and any associated branding, logos, or
//   trademarks may not be used to endorse or promote derived products
//   or services without prior written approval.
//
// Disclaimer:
// THIS SCRIPT AND ITS CODE ARE PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT. IN NO EVENT SHALL
// Fiber BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
// EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF USE,
// DATA, PROFITS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR RELATED TO THE USE
// OR INABILITY TO USE THIS SCRIPT, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//
// Unauthorized copying or reproduction of this script, in whole or in part,
// is a violation of applicable intellectual property laws and will result
// in legal action.

import 'dart:async';

import 'package:fiber_analytika/analytika.dart';
import 'package:fiber_analytika/testing.dart';
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/src/analytics/screen/section/screen_scanner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../analytika/support/root_harness.dart';
import '../../../analytika/support/scenario_harness.dart';

void main() {
  tearDown(() => AnalytikaCapture.describer = null);

  testScenario(
    description: 'a screen is named by the name of its route',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          routes: {
            '/': (context) => const Text('Home'),
            '/settings': (context) => const Text('Settings'),
          },
        ),
      );

      // Act
      unawaited(
        tester
            .state<NavigatorState>(find.byType(Navigator))
            .pushNamed('/settings'),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(latestVisits().map((visit) => visit.screen.value), [
        '/',
        '/settings',
      ]);
      expect(currentVisit().screen, const ScreenName('/settings'));
    },
  );

  testScenario(
    description:
        'a describer names a screen by its pattern and records its '
        'parameters',
    body: (tester) async {
      // Arrange
      AnalytikaCapture.describer = describeFake;

      // Act
      await tester.pumpWidget(
        rootApp(
          onGenerateRoute: (settings) => MaterialPageRoute<void>(
            settings: const RouteSettings(
              name: '/store/42?tab=2',
              arguments: FakeRouteState(
                pattern: '/store/:storeId',
                path: {'storeId': '42'},
                query: {'tab': '2'},
              ),
            ),
            builder: (context) => const Text('Store'),
          ),
        ),
      );

      // Assert
      final visit = currentVisit();
      expect(visit.screen, const ScreenName('/store/:storeId'));
      expect(visit.parameters, const [
        ScreenParameter(
          name: ScreenParameterName('storeId'),
          value: '42',
          source: ScreenParameterSource.path,
        ),
        ScreenParameter(
          name: ScreenParameterName('tab'),
          value: '2',
          source: ScreenParameterSource.query,
        ),
      ]);
    },
  );

  testScenario(
    description: 'ignored parameters and email addresses are never recorded',
    body: (tester) async {
      // Arrange
      AnalytikaCapture.describer = describeFake;

      AnalytikaCapture.stop();
      AnalytikaCapture.configure(
        ignoreParameters: [const ScreenParameterName('userId')],
      );
      AnalytikaCapture.start();

      // Act
      await tester.pumpWidget(
        rootApp(
          onGenerateRoute: (settings) => MaterialPageRoute<void>(
            settings: const RouteSettings(
              arguments: FakeRouteState(
                pattern: '/profile/:userId',
                path: {'userId': '7'},
                query: {'invite': 'ana@example.com', 'tab': 'posts'},
              ),
            ),
            builder: (context) => const Text('Profile'),
          ),
        ),
      );

      // Assert
      expect(currentVisit().parameters.map((parameter) => parameter.name), [
        const ScreenParameterName('tab'),
      ]);
    },
  );

  testScenario(
    description: 'a tap counts on the visit and on its screen at once',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          home: ElevatedButton(onPressed: () {}, child: const Text('Go')),
        ),
      );
      final heard = <int?>[];
      final subscription = Analytika.screens.current.taps.stream.listen(
        heard.add,
      );
      await tester.pump();

      // Act
      await tester.tap(find.text('Go'));
      await tester.pump();

      // Assert
      expect(heard, [0, 1]);
      expect(Analytika.screens.of(const ScreenName('/')).value.taps, 1);
      subscription.cancel().ignore();
    },
  );

  testScenario(
    description: 'dead taps and rage taps count on the visit',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(rootApp(home: const SizedBox.expand()));

      // Act
      for (var i = 0; i < 4; i++) {
        await tapAndWait(
          tester: tester,
          position: const Offset(100, 100),
          after: const Duration(milliseconds: 100),
        );
      }

      // Assert
      final visit = currentVisit();
      expect(visit.deadTaps, 4);
      expect(visit.rageTaps, 1);
      expect(visit.taps, 0);
    },
  );

  testScenario(
    description:
        'the counters written so far survive an app stopped by the '
        'system',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          home: ElevatedButton(onPressed: () {}, child: const Text('Go')),
        ),
      );

      // Act
      await tester.tap(find.text('Go'));
      await tester.tap(find.text('Go'));

      // Assert
      final row = rawRows('analytika_screen_visits').single;
      expect(row['taps'], 2);
      expect(row['exit'], isNull);
    },
  );

  testScenario(
    description: 'a dialog over the screen stops its visible time',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (context) => const AlertDialog(content: Text('Hi')),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 2));

      // Act
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 5));
      final covered = currentVisit();
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 1));

      // Assert
      expect(covered.visibleTime, lessThan(const Duration(seconds: 3)));
      expect(covered.activeTime, greaterThan(const Duration(seconds: 7)));
      final visit = currentVisit();
      expect(
        visit.visibleTime,
        lessThan(covered.visibleTime + const Duration(seconds: 2)),
      );
      expect(visit.visibleTime, greaterThan(covered.visibleTime));
    },
  );

  testScenario(
    description: 'the background stops the visible time',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(rootApp(home: const Text('Home')));
      await tester.pump(const Duration(seconds: 2));

      // Act
      goToBackground(tester);
      await tester.pump(const Duration(seconds: 10));
      comeBack(tester);
      await tester.pump(const Duration(seconds: 1));

      // Assert
      expect(currentVisit().visibleTime, const Duration(seconds: 3));
    },
  );

  testScenario(
    description:
        'the time to the first interaction is the visible time '
        'before the first tap',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          home: ElevatedButton(onPressed: () {}, child: const Text('Go')),
        ),
      );
      await tester.pump(const Duration(seconds: 2));

      // Act
      await tester.tap(find.text('Go'));
      await tester.pump(const Duration(seconds: 3));
      await tester.tap(find.text('Go'));

      // Assert
      expect(currentVisit().timeToFirstInteraction, const Duration(seconds: 2));
    },
  );

  testScenario(
    description: 'a keyed section is seen once shown for a second',
    body: (tester) async {
      // Arrange
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        rootApp(home: keyedSections(controller: controller)),
      );
      final heard = <int?>[];
      final subscription = Analytika.screens.current.sectionsSeen.stream.listen(
        heard.add,
      );
      await tester.pump();

      // Act
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();

      // Assert
      expect(seenSections(), ['s0', 's1', 's2']);
      expect(currentVisit().sectionsSeen, 3);
      expect(heard, [0, 3]);
      expect(currentVisit().sections.map((section) => section.order), [
        1,
        2,
        3,
      ]);
      subscription.cancel().ignore();
    },
  );

  testScenario(
    description: 'a section is not seen a moment before its second',
    body: (tester) async {
      // Arrange
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        rootApp(home: keyedSections(controller: controller)),
      );
      await tester.pump();

      // Act
      await tester.pump(const Duration(milliseconds: 999));
      final before = seenSections();
      await tester.pump(const Duration(milliseconds: 1));
      await tester.pump();

      // Assert
      expect(before, isEmpty);
      expect(seenSections(), ['s0', 's1', 's2']);
    },
  );

  testScenario(
    description: 'half of a section shown counts, less does not',
    body: (tester) async {
      // Arrange
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        rootApp(home: keyedSections(controller: controller)),
      );

      // Act
      controller.jumpTo(98);
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(seconds: 2));
      final belowHalf = seenSections();
      controller.jumpTo(100);
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(seconds: 2));

      // Assert
      expect(belowHalf, isNot(contains('s3')));
      expect(seenSections(), contains('s3'));
    },
  );

  testScenario(
    description: 'the visible fraction and the time of the rule can be set',
    body: (tester) async {
      // Arrange
      final controller = ScrollController();
      addTearDown(controller.dispose);
      AnalytikaCapture.stop();
      AnalytikaCapture.configure(
        sections: const SectionOptions(
          visibleFraction: 0.9,
          seenAfter: Duration(milliseconds: 300),
        ),
      );
      AnalytikaCapture.start();
      await tester.pumpWidget(
        rootApp(home: keyedSections(controller: controller)),
      );

      // Act
      controller.jumpTo(100);
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(milliseconds: 400));

      // Assert
      expect(seenSections(), ['s1', 's2']);
    },
  );

  testScenario(
    description: 'a semantics label and an AnalytikaName make sections',
    body: (tester) async {
      // Arrange
      final widget = ListView(
        children: [
          Semantics(label: 'offers', child: const SizedBox(height: 100)),
          const AnalytikaName(
            name: SectionName('reviews'),
            child: SizedBox(height: 100),
          ),
        ],
      );

      // Act
      await tester.pumpWidget(rootApp(home: widget));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();

      // Assert
      expect(seenSections(), ['offers', 'reviews']);
    },
  );

  testScenario(
    description: 'the sections of a nested scrollable show as it scrolls',
    body: (tester) async {
      // Arrange
      final inner = ScrollController();
      addTearDown(inner.dispose);
      await tester.pumpWidget(
        rootApp(
          home: ListView(
            children: [
              SizedBox(
                key: const ValueKey('carousel'),
                height: 200,
                child: ListView(
                  controller: inner,
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (var i = 0; i < 4; i++)
                      SizedBox(key: ValueKey('card$i'), width: 600),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      final before = seenSections();

      // Act
      await tester.drag(
        find.byKey(const ValueKey('card0')),
        const Offset(-1200, 0),
      );
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();

      // Assert
      expect(before, unorderedEquals(['carousel', 'card0']));
      expect(seenSections(), containsAll(['card2']));
      final depth = currentVisit().scrolls.single;
      expect(depth.scrollable, const ScrollableName('carousel'));
      expect(depth.percent, greaterThan(0));
      expect(currentVisit().timeToFirstInteraction, isNotNull);
    },
  );

  testScenario(
    description: 'nothing inside an AnalytikaIgnore is recorded',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          home: Scaffold(
            body: AnalytikaIgnore(
              child: Column(
                children: [
                  const SizedBox(key: ValueKey('secret'), height: 100),
                  ElevatedButton(onPressed: () {}, child: const Text('Pay')),
                  const TextField(key: ValueKey('card')),
                ],
              ),
            ),
          ),
        ),
      );

      // Act
      await tester.tap(find.text('Pay'));
      await tester.tap(find.byType(TextField));
      await tester.pump(const Duration(seconds: 2));

      // Assert
      final visit = currentVisit();
      expect(visit.taps, 0);
      expect(visit.fieldsFocused, 0);
      expect(visit.sections, isEmpty);
      expect(latestInteractions(), isEmpty);
    },
  );

  testScenario(
    description: 'a snack bar shown is counted once',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () =>
                    ScaffoldMessenger.of(context)
                        .showSnackBar(const SnackBar(content: Text('Saved'))),
                child: const Text('Save'),
              ),
            ),
          ),
        ),
      );

      // Act
      await tester.tap(find.text('Save'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // Assert
      expect(currentVisit().snackBars, 1);
    },
  );

  testScenario(
    description: 'an error under a text field is counted when it appears',
    body: (tester) async {
      // Arrange
      final form = GlobalKey<FormState>();
      await tester.pumpWidget(
        rootApp(
          home: Scaffold(
            body: Form(
              key: form,
              child: Column(
                children: [
                  TextFormField(validator: (value) => 'Required'),
                  ElevatedButton(
                    onPressed: () => form.currentState?.validate(),
                    child: const Text('Send'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Act
      await tester.tap(find.text('Send'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      await tester.tap(find.text('Send'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // Assert
      expect(currentVisit().fieldErrors, 1);
      expect(Analytika.screens.current.errorsShown.value, 1);
    },
  );

  testScenario(
    description: 'a field focused and the keyboard shown are counted',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(rootApp(home: const Scaffold(body: TextField())));

      // Act
      await tester.tap(find.byType(TextField));
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.resetViewInsets);
      await tester.pump();

      // Assert
      final visit = currentVisit();
      expect(visit.fieldsFocused, 1);
      expect(visit.keyboardShows, 1);
    },
  );

  testScenario(
    description:
        'the frames over the budget count as slow only while the '
        'screen is visible',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (context) => const Text('Hi'),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );

      // Act
      addFrameTimingsForTest([frameOf(40), frameOf(8)]);
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      addFrameTimingsForTest([frameOf(40)]);

      // Assert
      final visit = currentVisit();
      expect(visit.jankyFrames, 2);
      expect(visit.slowFrames, 1);
    },
  );

  testScenario(
    description: 'the scroll depth grows live',
    body: (tester) async {
      // Arrange
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        rootApp(home: keyedSections(controller: controller)),
      );
      final heard = <int?>[];
      final subscription = Analytika.screens.current.maxScrollPercent.stream
          .listen(heard.add);
      await tester.pump();

      // Act
      controller.jumpTo(300);
      await tester.pump();
      controller.jumpTo(100);
      await tester.pump();

      // Assert
      expect(heard, [null, 50]);
      expect(currentVisit().scrolls.single.percent, 50);
      expect(
        currentVisit().scrolls.single.scrollable,
        const ScrollableName('vertical 1'),
      );
      subscription.cancel().ignore();
    },
  );

  testScenario(
    description: 'each visit ends with its exit reason',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          routes: {
            '/': (context) => const Text('Home'),
            '/a': (context) => const Text('A'),
            '/b': (context) => const Text('B'),
          },
        ),
      );
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));

      // Act
      unawaited(navigator.pushNamed('/a'));
      await tester.pumpAndSettle();
      unawaited(navigator.pushReplacementNamed('/b'));
      await tester.pumpAndSettle();
      navigator.pop();
      await tester.pumpAndSettle();

      // Assert
      expect(latestVisits().map((visit) => visit.exit), [
        ScreenExit.covered,
        ScreenExit.replaced,
        ScreenExit.back,
        null,
      ]);
      final home = Analytika.screens.of(const ScreenName('/')).value;
      expect(home.visits, 2);
      expect(home.exits, {ScreenExit.covered: 1});
    },
  );

  testScenario(
    description:
        'what a screen adds up to and how often its sections are '
        'seen',
    body: (tester) async {
      // Arrange
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        rootApp(
          routes: {
            '/': (context) => keyedSections(controller: controller),
            '/other': (context) => const Text('Other'),
          },
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      unawaited(navigator.pushNamed('/other'));
      await tester.pumpAndSettle();

      // Act
      navigator.pop();
      await tester.pumpAndSettle();
      controller.jumpTo(600);
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pump(const Duration(seconds: 2));

      // Assert
      final stats = Analytika.screens.of(const ScreenName('/')).value;
      expect(stats.visits, 2);
      expect(stats.averageScrollDepth, 100);
      expect(stats.averageVisibleTime, isNotNull);
      final sections = {
        for (final section
            in Analytika.screens.sections(const ScreenName('/')).value)
          section.section.value: section,
      };
      expect(sections['s0']?.seenRate, 0.5);
      expect(sections['s3']?.seenRate, 0.5);
      expect(sections['s0']?.visits, 2);
    },
  );

  testScenario(
    description: 'nothing is recorded without the consent',
    body: (tester) async {
      // Arrange
      await tester.pumpWidget(
        rootApp(
          home: ElevatedButton(onPressed: () {}, child: const Text('Go')),
        ),
      );

      // Act
      await tester.tap(find.text('Go'));
      await tester.pump(const Duration(seconds: 2));

      // Assert
      expect(Analytika.screens.current.value, isNull);
      expect(Analytika.sessions.all.value, isEmpty);
    },
    consent: AnalytikaConsent.unknown,
  );

  testScenario(
    description: 'a stopped part counts nothing',
    body: (tester) async {
      // Arrange
      final controller = ScrollController();
      addTearDown(controller.dispose);
      AnalytikaCapture.taps.stop();
      AnalytikaCapture.scrolls.stop();
      await tester.pumpWidget(
        rootApp(
          home: Column(
            children: [
              ElevatedButton(onPressed: () {}, child: const Text('Go')),
              Expanded(child: keyedSections(controller: controller)),
            ],
          ),
        ),
      );

      // Act
      await tester.tap(find.text('Go'));
      controller.jumpTo(300);
      await tester.pump();

      // Assert
      final visit = currentVisit();
      expect(visit.taps, 0);
      expect(visit.scrolls, isEmpty);
    },
  );

  testScenario(
    description: 'no visit is recorded while the screens are stopped',
    body: (tester) async {
      // Arrange
      AnalytikaCapture.screens.stop();

      // Act
      await tester.pumpWidget(rootApp(home: const Text('Home')));

      // Assert
      expect(Analytika.screens.current.value, isNull);
    },
  );

  testScenario(
    description: 'two hundred sections are measured within a frame budget',
    body: (tester) async {
      // Arrange
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        rootApp(
          home: keyedSections(controller: controller, count: 200, height: 60),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));
      final scanner = ScreenScanner();
      const sections = SectionOptions();
      final scans = <Duration>[];

      // Act
      for (var frame = 0; frame < 60; frame++) {
        controller.jumpTo(frame * 40.0);
        await tester.pump(const Duration(microseconds: 16667));
        final watch = Stopwatch()..start();
        scanner.scan(
          root: tester.element(find.byType(SingleChildScrollView)),
          visibleFraction: sections.visibleFraction,
          maxSections: sections.maxSections,
        );
        scans.add(watch.elapsed);
      }

      // Assert
      final longest = scans.reduce((a, b) => a > b ? a : b);
      final total = scans.toSet().fold(
        Duration.zero,
        (sum, scan) => sum + scan,
      );
      debugPrint(
        '200 sections, 60 frames of scroll: longest measure $longest, '
        '${scans.toSet().length} measures, $total in all',
      );
      expect(longest, lessThan(const Duration(milliseconds: 8)));
      expect(currentVisit().sections, isNotEmpty);
    },
  );
}
