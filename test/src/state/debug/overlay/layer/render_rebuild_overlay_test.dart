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

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/state/debug/overlay/layer/rebuild_overlay_layer.dart';
import 'package:fiber_app/src/state/debug/overlay/layer/render_rebuild_overlay.dart';
import 'package:fiber_app/src/state/debug/overlay/painting/overlay_badge.dart';
import 'package:fiber_app/src/state/debug/records/overlay/debug_overlay_target.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/rendering.dart' show RenderConstrainedBox;
import 'package:material_ui/material_ui.dart';

const _heatColorAtTenRebuildsPerSecond = Color(0xEED50000);
const _fadedFlashes = Duration(seconds: 2);

final class VM extends ChangeNotifier {
  int a = 0;
  int b = 0;
  double opacity = 1;

  void incA() {
    a++;
    notifyListeners();
  }

  void incB() {
    b++;
    notifyListeners();
  }

  void fade(double value) {
    opacity = value;
    notifyListeners();
  }
}

int _appBuildsOutsideProviderBuilders = 0;

final class _Counted extends StatelessWidget {
  final Widget child;

  const _Counted(this.child);

  @override
  Widget build(BuildContext context) {
    _appBuildsOutsideProviderBuilders++;
    return child;
  }
}

const _tickerBuilderNotRebuiltByItsParent = ProviderBuilder<VM>(
  debugLabel: 'ticker',
  select: _selectA,
  builder: _tickerBox,
);

Widget _screen({
  required VM vm,
  bool isCShown = true,
  bool isTickerHidden = false,
  bool isOffstage = false,
  bool isExtraShown = false,
}) {
  return _Counted(
    Provider<VM>.value(
      value: vm,
      builder: (context, provider, child) => _Counted(
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProviderBuilder<VM>(
              key: const Key('a'),
              debugLabel: 'a',
              select: (p) => p.a,
              builder: (p) => SizedBox(width: 200, height: 40, child: Text('a ${p.a}')),
            ),
            ProviderBuilder<VM>(
              debugLabel: 'all',
              builder: (p) => SizedBox(
                width: 300,
                height: 60,
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: ProviderBuilder<VM>(
                    debugLabel: 'inner',
                    select: (p) => p.b,
                    builder: (p) => SizedBox(width: 100, height: 20, child: Text('${p.b}')),
                  ),
                ),
              ),
            ),
            if (isCShown)
              ProviderBuilder<VM>(
                debugLabel: 'c',
                select: (p) => p.b,
                builder: (p) => SizedBox(width: 120, height: 30, child: Text('c ${p.b}')),
              ),
            TickerMode(enabled: !isTickerHidden, child: _tickerBuilderNotRebuiltByItsParent),
            Offstage(
              offstage: isOffstage,
              child: ProviderBuilder<VM>(debugLabel: 'offstage', builder: (p) => const SizedBox(width: 50, height: 20)),
            ),
            if (isExtraShown)
              ProviderBuilder<VM>(debugLabel: 'extra', builder: (p) => const SizedBox(width: 50, height: 20)),
            ProviderOpacity<VM>(opacity: (p) => p.opacity, child: const SizedBox(width: 80, height: 20)),
            ElevatedButton(onPressed: () {}, child: const Text('button')),
          ],
        ),
      ),
    ),
  );
}

int _selectA(VM p) => p.a;

Widget _tickerBox(VM p) => const SizedBox(width: 50, height: 20);

Widget _app(Widget screen) => _Counted(MaterialApp(home: Scaffold(body: screen)));

RenderRebuildOverlay? _overlay(WidgetTester tester) {
  final finder = find.byType(RebuildOverlayLayer);
  if (finder.evaluate().isEmpty) return null;
  return tester.renderObject<RenderRebuildOverlay>(finder.first);
}

RenderRebuildOverlay _shownOverlay(WidgetTester tester) =>
    tester.renderObject<RenderRebuildOverlay>(find.byType(RebuildOverlayLayer).first);

Map<String, DebugOverlayTarget> _paintedBadgesByLabel(WidgetTester tester) => {
  for (final badge in _overlay(tester)?.debugBadges ?? const <OverlayBadge>[]) badge.target.label: badge.target,
};

RebuildOverlayEntry _entry(String label) => ProviderDebug.rebuildOverlayEntries.singleWhere((e) => e.label == label);

Future<void> _show(WidgetTester tester) async {
  ProviderDebug.isRebuildOverlayShown = true;
  await tester.pump();
  await tester.pump();
}

Future<List<String>> _captureDebugPrints(Future<void> Function() body) async {
  final logs = <String>[];
  final previous = debugPrint;
  debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');
  try {
    await body();
  } finally {
    debugPrint = previous;
  }
  return logs;
}

void _resetStatsWithoutTrackingAsTheOverlayEnablesIt() {
  resetProviderStats(false);
}

void main() {
  setUp(() {
    _resetStatsWithoutTrackingAsTheOverlayEnablesIt();
    _appBuildsOutsideProviderBuilders = 0;
  });

  tearDown(() {
    ProviderDebug.isRebuildOverlayShown = false;
    ProviderDebug.disable();
  });

  testWidgets('off by default: nothing inserted nor painted', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm)));

    // Act
    vm.incA();
    await tester.pump();

    // Assert
    expect(ProviderDebug.isRebuildOverlayShown, isFalse);
    expect(find.byType(RebuildOverlayLayer), findsNothing);
  });

  testWidgets('shows a badge per visible builder with its count at its top right '
      'corner', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm)));

    // Act
    await _show(tester);

    // Assert
    expect(find.byType(RebuildOverlayLayer), findsOneWidget, reason: 'inserted in the root Overlay');
    var badges = _paintedBadgesByLabel(tester);
    expect(badges.keys, containsAll(['a', 'all', 'inner', 'c']));
    for (final label in ['a', 'all', 'inner', 'c', 'ticker', 'offstage']) {
      expect(badges[label]?.count, 0, reason: '$label was already there: adopted at 0');
    }
    expect(badges.values.where((t) => t.kind == RebuildOverlayKind.opacity), hasLength(1));

    // Act
    vm.incA();
    await tester.pump();
    vm.incA();
    await tester.pump();

    // Assert
    badges = _paintedBadgesByLabel(tester);
    expect(badges['a']?.count, 2);
    expect(badges['all']?.count, 2);
    expect(badges['inner']?.count, 2, reason: 'rebuilt by all');
    expect(badges['c']?.count, 0);
    final badgeRect = _shownOverlay(tester).debugBadges.firstWhere((b) => b.target.label == 'a').rect;
    final builderRect = tester.getRect(find.byKey(const Key('a')));
    expect(badgeRect.right, moreOrLessEquals(builderRect.right));
    expect(badgeRect.top, moreOrLessEquals(builderRect.top));
    expect(_entry('a').rect, builderRect);
  });

  testWidgets('each rebuild reason has its color', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm)));
    await _show(tester);

    // Act
    vm.incB();
    await tester.pump();

    // Assert
    expect(_entry('c').lastReason, RebuildReason.selectChanged);
    expect(_entry('all').lastReason, RebuildReason.noSelect);
    expect(_entry('inner').lastReason, RebuildReason.parentRebuilt);
    expect(_entry('c').color, RebuildReason.selectChanged.color);
    expect(_entry('all').color, RebuildReason.noSelect.color);
    expect(_entry('inner').color, RebuildReason.parentRebuilt.color);

    // Act
    await tester.pumpWidget(_app(_screen(vm: vm, isExtraShown: true)));

    // Assert
    expect(_entry('extra').lastReason, RebuildReason.firstBuild, reason: 'mounted while the overlay is shown');
    expect(_entry('extra').color, RebuildReason.firstBuild.color);

    // Act
    await tester.pumpWidget(_app(_screen(vm: vm, isTickerHidden: true)));
    vm.incA();
    await tester.pump();
    await tester.pumpWidget(_app(_screen(vm: vm)));

    // Assert
    expect(_entry('ticker').lastReason, RebuildReason.shownAgain, reason: 'hidden, notified, then shown again');
    expect(_entry('ticker').color, RebuildReason.shownAgain.color);

    // Act
    await tester.pumpWidget(_app(_screen(vm: VM())));

    // Assert
    expect(_entry('a').lastReason, RebuildReason.notifierChanged);
    expect(_entry('a').color, RebuildReason.notifierChanged.color);

    // Act
    final vm2 = VM();
    await tester.pumpWidget(_app(_screen(vm: vm2)));
    await tester.pump(_fadedFlashes);
    vm2.incB();
    await tester.pump();

    // Assert
    expect(
      _overlay(tester),
      paints..something(
        (method, args) =>
            method == #drawRect &&
            (args[1] as Paint).style == PaintingStyle.fill &&
            (args[1] as Paint).color.withValues(alpha: 1).toARGB32() == RebuildReason.selectChanged.color.toARGB32() &&
            (args[1] as Paint).color.a > 0.2,
      ),
      reason: 'the flash is painted in the color of the reason',
    );
    expect(
      _overlay(tester),
      paints..something(
        (method, args) =>
            method == #drawRRect &&
            (args[1] as Paint).style == PaintingStyle.stroke &&
            (args[1] as Paint).color.toARGB32() == RebuildReason.parentRebuilt.color.toARGB32(),
      ),
      reason: 'the badge border is painted in the color of the reason',
    );
  });

  testWidgets('flashes fade, the heat follows the rate, and the overlay settles', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm)));
    await _show(tester);

    // Act
    for (var i = 0; i < 10; i++) {
      vm.incA();
      await tester.pump(const Duration(milliseconds: 50));
    }

    // Assert
    final hot = _entry('a');
    expect(hot.rate, 10);
    expect(hot.heatColor, _heatColorAtTenRebuildsPerSecond);
    expect(_entry('c').rate, 0);

    // Act
    await tester.pumpAndSettle();

    // Assert
    expect(_entry('a').rate, 0);
    expect(_entry('a').count, 10);
    expect(tester.binding.hasScheduledFrame, isFalse, reason: 'the overlay repaints itself while fading, then settles');
  });

  testWidgets('hidden builders and builders under an opaque route get no badge', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm, isTickerHidden: true, isOffstage: true)));

    // Act
    await _show(tester);

    // Assert
    final badges = _paintedBadgesByLabel(tester);
    expect(badges.keys, containsAll(['a', 'all', 'c']));
    expect(badges.keys, isNot(contains('ticker')));
    expect(badges.keys, isNot(contains('offstage')));
    expect(_entry('ticker').rect, isNull);
    expect(_entry('offstage').rect, isNull);
    expect(_entry('a').isVisible, isTrue);

    // Act
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(MaterialPageRoute<void>(builder: (_) => const Text('page 2')));
    await tester.pumpAndSettle();

    // Assert
    expect(_paintedBadgesByLabel(tester), isEmpty);
    expect(find.byType(RebuildOverlayLayer), findsOneWidget, reason: 'the overlay stays on top of the new route');

    // Act
    navigator.pop();
    await tester.pumpAndSettle();

    // Assert
    expect(_paintedBadgesByLabel(tester).keys, contains('a'));
  });

  testWidgets('badges follow scrolling, clipped by the viewport', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(
      _app(
        Provider<VM>.value(
          value: vm,
          builder: (context, provider, child) => ListView(
            children: [
              for (var i = 0; i < 30; i++)
                ProviderBuilder<VM>(
                  debugLabel: 'row $i',
                  select: (p) => p.a,
                  builder: (p) => SizedBox(height: 50, child: Text('$i')),
                ),
            ],
          ),
        ),
      ),
    );
    await _show(tester);
    final before = _shownOverlay(tester).debugBadges.firstWhere((b) => b.target.label == 'row 2').rect;

    // Act
    await tester.drag(find.byType(ListView), const Offset(0, -100));
    await tester.pump();
    await tester.pump();

    // Assert
    final after = _shownOverlay(tester).debugBadges.firstWhere((b) => b.target.label == 'row 2').rect;
    expect(after.top, moreOrLessEquals(before.top - 100));
    expect(_paintedBadgesByLabel(tester).keys, isNot(contains('row 0')), reason: 'rows scrolled out are not shown');
    expect(_entry('row 0').rect, isNull);
  });

  testWidgets('disposed builders are removed', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm)));
    await _show(tester);

    // Assert
    expect(_paintedBadgesByLabel(tester).keys, contains('c'));

    // Act
    await tester.pumpWidget(_app(_screen(vm: vm, isCShown: false)));
    await tester.pump();

    // Assert
    expect(_paintedBadgesByLabel(tester).keys, isNot(contains('c')));
    expect(ProviderDebug.rebuildOverlayEntries.map((e) => e.label), isNot(contains('c')));
  });

  testWidgets('toggling off or disabling the tracking removes everything, toggling on '
      'again at runtime shows it back', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm)));
    await _show(tester);

    // Assert
    expect(find.byType(RebuildOverlayLayer), findsOneWidget);

    // Act
    ProviderDebug.isRebuildOverlayShown = false;
    await tester.pump();

    // Assert
    expect(find.byType(RebuildOverlayLayer), findsNothing);

    // Act
    await _show(tester);

    // Assert
    expect(_paintedBadgesByLabel(tester).keys, contains('a'));

    // Act
    ProviderDebug.disable();
    await tester.pump();

    // Assert
    expect(ProviderDebug.isRebuildOverlayShown, isFalse, reason: 'disable also hides the overlay');
    expect(find.byType(RebuildOverlayLayer), findsNothing);
  });

  testWidgets('the overlay never rebuilds the app', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm)));
    final builds = _appBuildsOutsideProviderBuilders;
    final builderBuilds = {for (final c in ProviderDebug.stats.consumers) c.label: c.builds};

    // Act
    await _show(tester);
    await tester.pump(const Duration(milliseconds: 300));
    final logs = await _captureDebugPrints(() => tester.tapAt(_shownOverlay(tester).debugBadges.first.rect.center));

    // Assert
    expect(logs, hasLength(1), reason: 'tapping a badge only prints');

    // Act
    await tester.pumpAndSettle();
    ProviderDebug.isRebuildOverlayShown = false;
    await tester.pumpAndSettle();

    // Assert
    expect(_appBuildsOutsideProviderBuilders, builds);
    for (final c in ProviderDebug.stats.consumers) {
      expect(c.builds, builderBuilds[c.label] ?? 0, reason: c.label);
    }
  });

  testWidgets('tapping a badge prints why it rebuilt, tapping the legend prints '
      'every visible badge, elsewhere the app gets the taps', (tester) async {
    // Arrange
    final vm = VM();
    var pressed = 0;
    await tester.pumpWidget(
      _app(
        Provider<VM>.value(
          value: vm,
          builder: (context, provider, child) => Center(
            child: ProviderBuilder<VM>(
              debugLabel: 'a',
              select: (p) => p.a,
              builder: (p) => ElevatedButton(
                onPressed: () => pressed++,
                child: SizedBox(width: 200, height: 100, child: Text('${p.a}')),
              ),
            ),
          ),
        ),
      ),
    );
    await _show(tester);
    vm.incA();
    await tester.pump();
    final badge = _shownOverlay(tester).debugBadges.single.rect;

    // Act
    var logs = await _captureDebugPrints(() => tester.tapAt(badge.center));

    // Assert
    expect(pressed, 0, reason: 'the badge got the tap');
    expect(
      logs.single,
      startsWith(
        'provider: [a] 1 builds, 1.0/s, last: select 0 → 1, '
        'after VM.incA (render_rebuild_overlay_test.dart:',
      ),
    );

    // Act
    await tester.tap(find.text('1'));

    // Assert
    expect(pressed, 1);

    // Act
    final legend = _shownOverlay(tester).debugLegend!;
    logs = await _captureDebugPrints(() => tester.tapAt(legend.center));

    // Assert
    expect(logs.single, startsWith('provider: rebuild overlay, 1 visible'));
    expect(logs.single, contains('[a] 1 builds'));
  });

  testWidgets('ProviderOpacity updates get a badge', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(_app(_screen(vm: vm)));
    await _show(tester);

    // Act
    vm.fade(0.5);
    await tester.pump();

    // Assert
    final entry = ProviderDebug.rebuildOverlayEntries.singleWhere((e) => e.kind == RebuildOverlayKind.opacity);
    expect(entry.count, 1);
    expect(entry.color, ProviderDebug.renderUpdateColor);
    expect(entry.isVisible, isTrue);
    expect(entry.describe(), contains('1 opacity updates'));
  });

  testWidgets('a press on a badge that the system cancels prints nothing', (tester) async {
    // Arrange
    final vm = VM();
    await tester.pumpWidget(
      _app(
        Provider<VM>.value(
          value: vm,
          builder: (context, provider, child) => Center(
            child: ProviderBuilder<VM>(
              debugLabel: 'a',
              select: (p) => p.a,
              builder: (p) => SizedBox(width: 200, height: 100, child: Text('${p.a}')),
            ),
          ),
        ),
      ),
    );
    await _show(tester);
    vm.incA();
    await tester.pump();
    final badge = _shownOverlay(tester).debugBadges.single.rect;

    // Act
    final logs = await _captureDebugPrints(() async {
      final gesture = await tester.startGesture(badge.center);
      await gesture.cancel();
      await gesture.removePointer();
      await tester.pump();
    });

    // Assert
    expect(logs, isEmpty);
  });

  testWidgets('lays out dry at the size of its child, or of the whole space with none', (tester) async {
    // Arrange
    const constraints = BoxConstraints(maxWidth: 300, maxHeight: 200);
    final alone = RenderRebuildOverlay(isAuto: true);
    final wrapping = RenderRebuildOverlay(isAuto: true)
      ..child = RenderConstrainedBox(additionalConstraints: BoxConstraints.tight(const Size(40, 30)));

    // Act
    final aloneSize = alone.getDryLayout(constraints);
    final wrappingSize = wrapping.getDryLayout(constraints);

    // Assert
    expect(aloneSize, const Size(300, 200));
    expect(wrappingSize, const Size(40, 30));
  });

  testWidgets('follows the view it is given', (tester) async {
    // Arrange
    final overlay = RenderRebuildOverlay(isAuto: true);

    // Act
    overlay.view = tester.view;
    final shown = overlay.view;
    overlay.view = null;

    // Assert
    expect(shown, same(tester.view));
    expect(overlay.view, isNull);
  });
}
