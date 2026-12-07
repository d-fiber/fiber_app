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

import 'dart:convert';

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/widgets.dart';

final class ProviderMyView extends ChangeNotifier {
  String title = 'title';
  String subtitle = 'subtitle';

  void setTitle(String value) {
    title = value;
    notifyListeners();
  }

  void setSubtitle(String value) {
    subtitle = value;
    notifyListeners();
  }

  void touch() {
    notifyListeners();
  }

  bool get debugHasListeners => hasListeners;
}

final class _UntrackedNotifier extends ProviderNotifier<int> {
  _UntrackedNotifier() : super(0);
}

Future<void> _touchTwiceEnablingWarningsBeforeTheSecond({
  required WidgetTester tester,
  required ProviderMyView vm,
}) async {
  await tester.pumpWidget(_app(vm: vm));
  vm.touch();
  await tester.pump();
  ProviderDebug.enable(warnOnUselessNotify: true);
  vm.touch();
  await tester.pump();
}

Widget _app({
  required ProviderMyView vm,
  bool select = true,
  String? titleLabel,
}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Provider.value(
      value: vm,
      builder: (context, provider, child) => Column(
        children: [
          ProviderBuilder<ProviderMyView>(
            debugLabel: titleLabel,
            select: select ? (p) => p.title : null,
            builder: (p) => Text(p.title),
          ),
          ProviderBuilder<ProviderMyView>(
            select: select ? (p) => p.subtitle : null,
            builder: (p) => Text(p.subtitle),
          ),
        ],
      ),
    ),
  );
}

void main() {
  group('two consumers of a ProviderMyView', () {
    late ProviderMyView vm;

    setUp(() {
      vm = ProviderMyView();
      resetProviderStats();
    });

    tearDown(() {
      ProviderDebug.disable();
      ProviderDebug.reset();
      ProviderDebug.warnOnUselessNotify = false;
    });

    testWidgets('nothing is tracked while disabled', (tester) async {
      // Arrange
      ProviderDebug.disable();
      await tester.pumpWidget(_app(vm: vm));

      // Act
      vm.touch();
      await tester.pump();

      // Assert
      final stats = ProviderDebug.stats;
      expect(stats.enabled, isFalse);
      expect(stats.consumers, isEmpty);
      expect(stats.notifiers, isEmpty);
      expect(
        vm.debugHasListeners,
        isTrue,
        reason: 'only the listeners of the consumers remain',
      );
      expect(ProviderDebug.report(), contains('tracking disabled'));
    });

    testWidgets('counts builds and skipped notifies per consumer', (
      tester,
    ) async {
      // Arrange
      await tester.pumpWidget(_app(vm: vm, titleLabel: 'title'));

      // Act
      vm.setTitle('new');
      await tester.pump();
      vm.setSubtitle('new subtitle');
      await tester.pump();

      // Assert
      final consumers = ProviderDebug.stats.consumers;
      expect(consumers, hasLength(2));

      final title = consumers.firstWhere((c) => c.label == 'title');
      expect(title.builds, 2);
      expect(title.skippedNotifies, 1);
      expect(title.hasSelect, isTrue);
      expect(title.mounted, isTrue);

      final subtitle = consumers.firstWhere((c) => c.label != 'title');
      expect(subtitle.builds, 2);
      expect(subtitle.skippedNotifies, 1);
      expect(
        subtitle.label,
        startsWith('ProviderBuilder<ProviderMyView>'),
        reason:
            'without debugLabel, the label is the widget type and the '
            'creation location',
      );
      expect(subtitle.widgetType, 'ProviderBuilder<ProviderMyView>');
      expect(
        subtitle.location,
        anyOf(isNull, contains('provider_debug_test.dart:')),
      );

      final notifier = ProviderDebug.statsFor(vm);
      expect(notifier?.notifies, 2);
      expect(notifier?.uselessNotifies, 0);
      expect(notifier?.consumers, 2);
      expectNoUselessNotifies();
    });

    testWidgets('detects useless notifies and names the calling method', (
      tester,
    ) async {
      // Arrange
      const sameTitle = 'title';
      await tester.pumpWidget(_app(vm: vm));

      // Act
      vm.touch();
      await tester.pump();
      vm.setTitle(sameTitle);
      await tester.pump();
      vm.touch();
      await tester.pump();

      // Assert
      final notifier = ProviderDebug.statsFor(vm);
      expect(notifier?.notifies, 3);
      expect(notifier?.uselessNotifies, 3);
      expect(notifier?.uselessSites, hasLength(2));
      expect(notifier?.uselessSites.first.count, 2);
      expect(
        notifier?.uselessSites.first.origin,
        startsWith('ProviderMyView.touch (provider_debug_test.dart:'),
      );
      expect(
        notifier?.uselessSites.last.origin,
        startsWith('ProviderMyView.setTitle (provider_debug_test.dart:'),
      );
      expect(
        notifier?.uselessSites.first.stack.first,
        notifier?.uselessSites.first.origin,
      );

      expect(
        expectNoUselessNotifies,
        throwsA(
          isA<TestFailure>().having(
            (e) => e.message,
            'message',
            allOf(
              contains('ProviderMyView#'),
              contains('ProviderMyView.touch'),
            ),
          ),
        ),
      );
    });

    testWidgets(
      'a notify is resolved as useless or useful without pumping a frame',
      (tester) async {
        // Arrange
        await tester.pumpWidget(_app(vm: vm));

        // Act
        vm.touch();

        // Assert
        expect(
          ProviderDebug.statsFor(vm)?.uselessNotifies,
          1,
          reason:
              'without a pump nothing is dirty, so the notify is already '
              'known as useless',
        );

        // Act
        vm.setTitle('changed');

        // Assert
        expect(
          ProviderDebug.statsFor(vm)?.uselessNotifies,
          1,
          reason: 'a consumer is scheduled to rebuild: the notify is useful',
        );

        // Act
        await tester.pump();

        // Assert
        expect(ProviderDebug.statsFor(vm)?.uselessNotifies, 1);
      },
    );

    testWidgets('notifies in the same frame as a rebuild count as useful', (
      tester,
    ) async {
      // Arrange
      await tester.pumpWidget(_app(vm: vm));

      // Act
      vm
        ..setTitle('a')
        ..touch();
      await tester.pump();

      // Assert
      final notifier = ProviderDebug.statsFor(vm);
      expect(notifier?.notifies, 2);
      expect(notifier?.uselessNotifies, 0);
    });

    testWidgets('consumers without select make every notify useful', (
      tester,
    ) async {
      // Arrange
      await tester.pumpWidget(_app(vm: vm, select: false));

      // Act
      vm.touch();
      await tester.pump();

      // Assert
      final stats = ProviderDebug.stats;
      expect(stats.uselessNotifies, 0);
      expect(
        stats.consumers.every((c) => c.builds == 2 && !c.hasSelect),
        isTrue,
      );
    });

    testWidgets('expectNoUselessNotifies can target one notifier', (
      tester,
    ) async {
      // Arrange
      final other = ProviderMyView();
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              Provider.value(
                value: vm,
                builder: (context, provider, child) =>
                    ProviderBuilder<ProviderMyView>(
                      select: (p) => p.title,
                      builder: (p) => Text(p.title),
                    ),
              ),
              Provider.value(
                value: other,
                builder: (context, provider, child) =>
                    ProviderBuilder<ProviderMyView>(
                      select: (p) => p.title,
                      builder: (p) => Text(p.title),
                    ),
              ),
            ],
          ),
        ),
      );

      // Act
      other.touch();
      vm.setTitle('x');
      await tester.pump();

      // Assert
      expectNoUselessNotifies(notifier: vm);
      expect(
        () => expectNoUselessNotifies(notifier: other, reason: 'other'),
        throwsA(isA<TestFailure>()),
      );
    });

    testWidgets(
      'warnOnUselessNotify prints one debugPrint per useless notify made '
      'while it is on',
      (tester) async {
        // Arrange
        final logs = <String>[];
        final previous = debugPrint;
        debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');

        // Act
        try {
          await _touchTwiceEnablingWarningsBeforeTheSecond(
            tester: tester,
            vm: vm,
          );
        } finally {
          debugPrint = previous;
        }

        // Assert
        expect(logs, hasLength(1));
        expect(
          logs.single,
          contains('useless notifyListeners() on ProviderMyView#'),
        );
        expect(logs.single, contains('ProviderMyView.touch'));
      },
    );

    testWidgets(
      'disable removes the listeners, a dispose is tracked, reset clears',
      (tester) async {
        // Arrange
        await tester.pumpWidget(_app(vm: vm));
        vm.touch();
        await tester.pump();

        // Act
        ProviderDebug.disable();
        vm.touch();
        await tester.pump();

        // Assert
        expect(ProviderDebug.statsFor(vm)?.notifies, 1);

        // Act
        ProviderDebug.enable();
        vm.setTitle('new');
        await tester.pump();
        vm.touch();
        await tester.pump();

        // Assert
        expect(
          ProviderDebug.statsFor(vm)?.notifies,
          2,
          reason:
              're-enabled, the notifier is tracked again from the next build: '
              'the setTitle made right after enable is not counted, the '
              'title consumer rebuilt and listens again for the touch',
        );

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        final stats = ProviderDebug.stats;
        expect(stats.consumers.every((c) => !c.mounted), isTrue);
        expect(stats.notifiers.single.consumers, 0);
        expect(ProviderDebug.report(), contains('(disposed)'));
        expect(vm.debugHasListeners, isFalse);

        // Act
        ProviderDebug.reset();

        // Assert
        expect(ProviderDebug.stats.consumers, isEmpty);
        expect(ProviderDebug.stats.notifiers, isEmpty);
      },
    );

    testWidgets('reset keeps tracking the consumers still mounted', (
      tester,
    ) async {
      // Arrange
      await tester.pumpWidget(_app(vm: vm));
      vm.touch();
      await tester.pump();

      // Act
      resetProviderStats();

      // Assert
      expect(ProviderDebug.statsFor(vm)?.notifies, 0);

      // Act
      vm.touch();
      await tester.pump();

      // Assert
      expect(ProviderDebug.statsFor(vm)?.uselessNotifies, 1);
    });

    testWidgets(
      'follows a change of notifier instance and leaves the previous one',
      (tester) async {
        // Arrange
        await tester.pumpWidget(_app(vm: vm));
        final next = ProviderMyView();

        // Act
        await tester.pumpWidget(_app(vm: next));

        // Assert
        expect(vm.debugHasListeners, isFalse);

        // Act
        next.touch();
        await tester.pump();

        // Assert
        expect(ProviderDebug.statsFor(next)?.uselessNotifies, 1);
        expect(ProviderDebug.statsFor(next)?.consumers, 2);
        expect(ProviderDebug.statsFor(vm)?.consumers, 0);
      },
    );

    testWidgets(
      'report and toJson describe the notifiers, the consumers and the '
      'useless notifies',
      (tester) async {
        // Arrange
        await tester.pumpWidget(_app(vm: vm, titleLabel: 'title'));

        // Act
        vm.touch();
        await tester.pump();

        // Assert
        final report = ProviderDebug.report();
        expect(report, contains('provider debug report'));
        expect(report, contains('1 notifies, 1 useless, 2 consumer(s)'));
        expect(report, contains('useless x1 from ProviderMyView.touch'));
        expect(
          report,
          contains('title [select]: 1 builds, 1 skipped notifies'),
        );

        final json = jsonDecode(
          jsonEncode(ProviderDebug.toJson()),
        ) as Map<String, Object?>;
        expect(json['enabled'], isTrue);
        expect(json['consumers'], hasLength(2));
        final notifiers = json['notifiers']! as List<Object?>;
        final notifier = notifiers.single! as Map<String, Object?>;
        expect(notifier['type'], 'ProviderMyView');
        expect(notifier['uselessNotifies'], 1);
        expect(ProviderDebug.statsExtension, 'ext.provider.stats');
      },
    );
  });

  test('expectNoUselessNotifies fails for a notifier that is not tracked', () {
    // Arrange
    resetProviderStats();
    final p = _UntrackedNotifier();

    // Act
    void check() => expectNoUselessNotifies(notifier: p);

    // Assert
    try {
      expect(check, throwsA(isA<TestFailure>()));
    } finally {
      ProviderDebug.disable();
      ProviderDebug.reset();
      p.dispose();
    }
  });

  group('switching the tracking in any order', () {
    tearDown(() {
      ProviderDebug.disable();
      ProviderDebug.reset();
      ProviderDebug.explainRebuilds = false;
    });

    test('disable, reset and report before any enable do not throw', () {
      // Act
      ProviderDebug.disable();
      ProviderDebug.reset();
      final report = ProviderDebug.report();

      // Assert
      expect(ProviderDebug.enabled, isFalse);
      expect(report, contains('tracking disabled'));
      expect(ProviderDebug.statsFor(ProviderMyView()), isNull);
    });

    testWidgets('enable twice counts each build once', (tester) async {
      // Arrange
      final vm = ProviderMyView();
      ProviderDebug.enable();
      ProviderDebug.enable();
      await tester.pumpWidget(_app(vm: vm, titleLabel: 'title'));

      // Act
      vm.setTitle('new');
      await tester.pump();

      // Assert
      final title = ProviderDebug.stats.consumers.singleWhere(
        (consumer) => consumer.label == 'title',
      );
      expect(title.builds, 2);
      expect(ProviderDebug.statsFor(vm)?.notifies, 1);
    });

    testWidgets('explainRebuilds left on after disable prints nothing', (
      tester,
    ) async {
      // Arrange
      final printed = <String>[];
      final previousPrint = debugPrint;
      debugPrint = (message, {wrapWidth}) => printed.add(message ?? '');
      final vm = ProviderMyView();
      ProviderDebug.enable(explainRebuilds: true);
      ProviderDebug.disable();
      await tester.pumpWidget(_app(vm: vm));

      // Act
      vm.setTitle('new');
      await tester.pump();
      debugPrint = previousPrint;

      // Assert
      expect(printed, isEmpty);
      expect(ProviderDebug.rebuildLog, isEmpty);
    });

    testWidgets('enable while builders are shown tracks them from then on', (
      tester,
    ) async {
      // Arrange
      final vm = ProviderMyView();
      await tester.pumpWidget(_app(vm: vm, titleLabel: 'title'));
      vm.setTitle('before');
      await tester.pump();

      // Act
      ProviderDebug.enable();
      vm.setTitle('after');
      await tester.pump();

      // Assert
      final title = ProviderDebug.stats.consumers.singleWhere(
        (consumer) => consumer.label == 'title',
      );
      expect(title.builds, 1);
      expect(ProviderDebug.statsFor(vm)?.uselessNotifies, 0);
    });
  });
}
