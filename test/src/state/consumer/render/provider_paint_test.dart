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

import 'dart:math';

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _ltr(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

final class _Visual {
  double progress = 0;
  int other = 0;
}

final class _ProviderVisual extends ProviderNotifier<_Visual> {
  int listeners = 0;

  _ProviderVisual() : super(_Visual());

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    listeners++;
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    listeners--;
  }

  void setProgress(double v) {
    state.progress = v;
    notifyListeners();
  }

  void touch() {
    state.other++;
    notifyListeners();
  }
}

final class _BuildAndPaintProbe extends StatelessWidget {
  final List<int> builds;
  final List<int> paints;

  const _BuildAndPaintProbe({required this.builds, required this.paints});

  @override
  Widget build(BuildContext context) {
    builds[0]++;
    return CustomPaint(
      size: const Size(20, 20),
      painter: _CountingPainter(paints),
    );
  }
}

final class _CountingPainter extends CustomPainter {
  final List<int> paints;

  _CountingPainter(this.paints);

  @override
  void paint(Canvas canvas, Size size) => paints[0]++;

  @override
  bool shouldRepaint(_CountingPainter oldDelegate) => false;
}

final class _ValuePainter extends CustomPainter {
  final double value;
  final void Function(double) onPaint;

  _ValuePainter({required this.value, required this.onPaint});

  @override
  void paint(Canvas canvas, Size size) => onPaint(value);

  @override
  bool shouldRepaint(_ValuePainter oldDelegate) => oldDelegate.value != value;
}

final class _Values {
  int v = 0;
  List<int> list = [0, 3];
}

final class _ValuesNotifier extends ProviderNotifier<_Values> {
  _ValuesNotifier() : super(_Values());

  void inc() {
    state.v++;
    notifyListeners();
  }

  void setList(List<int> l) {
    state.list = l;
    notifyListeners();
  }
}

final _painted = <int>[];

void _identicalPainterOfV(_ValuesNotifier provider, Canvas canvas, Size size) =>
    _painted.add(provider.state.v);

final class _ParentNotifyingDuringBuild extends StatefulWidget {
  final Widget Function() child;

  const _ParentNotifyingDuringBuild({super.key, required this.child});

  @override
  State<_ParentNotifyingDuringBuild> createState() =>
      _ParentNotifyingDuringBuildState();
}

final class _ParentNotifyingDuringBuildState
    extends State<_ParentNotifyingDuringBuild> {
  bool incOnBuild = false;

  /// The notifier, read in [didChangeDependencies] because `context.read`
  /// asserts while this widget builds.
  late _ValuesNotifier _notifier;

  void rebuildAndInc() => setState(() => incOnBuild = true);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _notifier = context.read<_ValuesNotifier>();
  }

  @override
  Widget build(BuildContext context) {
    if (incOnBuild) {
      incOnBuild = false;
      _notifier.inc();
    }
    return widget.child();
  }
}

void _notifyWithThrowingSelectThenNotifyWhileDirty(_ValuesNotifier n) => n
  ..setList([])
  ..setList([5, 7]);

void _markDirtyThenNotify({
  required WidgetTester tester,
  required _ValuesNotifier n,
}) {
  tester.element(find.byType(ProviderPaint<_ValuesNotifier>)).markNeedsBuild();
  n.setList([5, 7]);
}

void main() {
  group('ProviderPaint', () {
    testWidgets('repaints without rebuilding nor laying out again', (
      tester,
    ) async {
      // Arrange
      final p = _ProviderVisual();
      final painted = <double>[];
      await tester.pumpWidget(
        _ltr(
          Provider<_ProviderVisual>.value(
            value: p,
            builder: (context, provider, child) => Center(
              child: ProviderPaint<_ProviderVisual>(
                select: (p) => p.state.progress,
                size: const Size(100, 4),
                painter: (provider, canvas, size) =>
                    painted.add(provider.state.progress),
              ),
            ),
          ),
        ),
      );
      final widget = tester.widget(find.byType(CustomPaint));
      final render = tester.renderObject<RenderCustomPaint>(
        find.byType(CustomPaint),
      );

      // Assert
      expect(painted, [0]);

      // Act
      p.setProgress(0.5);

      // Assert
      expect(render.debugNeedsLayout, isFalse);
      expect(render.debugNeedsPaint, isTrue);

      // Act
      await tester.pump();

      // Assert
      expect(painted, [0, 0.5]);

      // Act
      p.touch();

      // Assert
      expect(
        render.debugNeedsPaint,
        isFalse,
        reason: 'an unselected change does not repaint',
      );
      expect(
        tester.binding.hasScheduledFrame,
        isFalse,
        reason: 'an unselected change schedules no frame',
      );

      // Act
      await tester.pump();

      // Assert
      expect(painted, [0, 0.5]);

      // Act
      for (var i = 1; i <= 10; i++) {
        p.setProgress(i / 10);
      }
      await tester.pump();

      // Assert
      expect(
        painted.last,
        1.0,
        reason: 'a burst repaints with the latest state',
      );
      expect(painted.length, lessThanOrEqualTo(4));
      expect(
        identical(tester.widget(find.byType(CustomPaint)), widget),
        isTrue,
        reason: 'not rebuilt',
      );
    });

    testWidgets('without select, repaints on every evaluated notify', (
      tester,
    ) async {
      // Arrange
      final p = _ProviderVisual();
      var paints = 0;
      await tester.pumpWidget(
        _ltr(
          Provider<_ProviderVisual>.value(
            value: p,
            builder: (context, provider, child) =>
                ProviderPaint<_ProviderVisual>(
                  size: const Size(10, 10),
                  painter: (provider, canvas, size) => paints++,
                ),
          ),
        ),
      );

      // Assert
      expect(paints, 1);

      // Act
      p.touch();
      await tester.pump();

      // Assert
      expect(paints, 2);
    });

    testWidgets('with a child, the child is not rebuilt nor repainted', (
      tester,
    ) async {
      // Arrange
      final p = _ProviderVisual();
      final builds = [0];
      final paints = [0];
      var painted = 0;
      await tester.pumpWidget(
        _ltr(
          Provider<_ProviderVisual>.value(
            value: p,
            builder: (context, provider, child) => Center(
              child: ProviderPaint<_ProviderVisual>(
                select: (p) => p.state.progress,
                painter: (provider, canvas, size) => painted++,
                child: RepaintBoundary(
                  child: _BuildAndPaintProbe(builds: builds, paints: paints),
                ),
              ),
            ),
          ),
        ),
      );

      // Act
      p.setProgress(0.3);
      await tester.pump();

      // Assert
      expect(painted, 2);
      expect(builds[0], 1);
      expect(paints[0], 1);
      expect(
        tester.getSize(find.byType(ProviderPaint<_ProviderVisual>)),
        const Size(20, 20),
      );
    });

    testWidgets(
      'does not paint while hidden, follows a new instance and leaves no '
      'listener after dispose',
      (tester) async {
        // Arrange
        final a = _ProviderVisual();
        final b = _ProviderVisual()..state.progress = 0.9;
        var enabled = true;
        var current = a;
        late StateSetter setOuter;
        final painted = <double>[];
        await tester.pumpWidget(
          _ltr(
            StatefulBuilder(
              builder: (context, set) {
                setOuter = set;
                return Provider<_ProviderVisual>.value(
                  value: current,
                  builder: (context, provider, child) => TickerMode(
                    enabled: enabled,
                    child: ProviderPaint<_ProviderVisual>(
                      select: (p) => p.state.progress,
                      size: const Size(10, 10),
                      painter: (provider, canvas, size) =>
                          painted.add(provider.state.progress),
                    ),
                  ),
                );
              },
            ),
          ),
        );
        setOuter(() => enabled = false);
        await tester.pump();
        painted.clear();

        // Act
        a.setProgress(0.4);
        await tester.pump();

        // Assert
        expect(painted, isEmpty, reason: 'hidden');

        // Act
        setOuter(() => enabled = true);
        await tester.pump();

        // Assert
        expect(painted, [0.4]);

        // Act
        setOuter(() => current = b);
        await tester.pump();

        // Assert
        expect(painted.last, 0.9);
        expect(a.listeners, 0);
        expect(b.listeners, 1);

        // Act
        painted.clear();
        a.setProgress(0.1);
        await tester.pump();

        // Assert
        expect(painted, isEmpty);

        // Act
        b.setProgress(0.2);
        await tester.pump();

        // Assert
        expect(painted, [0.2]);

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        expect(b.listeners, 0);
      },
    );

    testWidgets(
      'paints the same values as a CustomPaint in a ProviderBuilder over 500 '
      'random steps',
      (tester) async {
        // Arrange
        final random = Random(7);
        final p = _ProviderVisual();
        double? reference;
        double? direct;
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderVisual>.value(
              value: p,
              builder: (context, provider, child) => Column(
                children: [
                  ProviderBuilder<_ProviderVisual>(
                    select: (p) => p.state.progress,
                    builder: (p) => CustomPaint(
                      size: const Size(10, 10),
                      painter: _ValuePainter(
                        value: p.state.progress,
                        onPaint: (v) => reference = v,
                      ),
                    ),
                  ),
                  ProviderPaint<_ProviderVisual>(
                    select: (p) => p.state.progress,
                    size: const Size(10, 10),
                    painter: (provider, canvas, size) =>
                        direct = provider.state.progress,
                  ),
                ],
              ),
            ),
          ),
        );

        for (var step = 0; step < 500; step++) {
          // Act
          for (var n = random.nextInt(4); n > 0; n--) {
            if (random.nextBool()) {
              p.setProgress(random.nextInt(5) / 4);
            } else {
              p.touch();
            }
          }
          await tester.pump();

          // Assert
          expect(direct, reference, reason: 'step $step');
          expect(direct, p.state.progress, reason: 'step $step');
        }
      },
    );
  });

  group('ProviderPaint stale canvas', () {
    setUp(_painted.clear);

    for (final select in [true, false]) {
      testWidgets(
        'rebuilt by its parent in the frame of a notify during build, paints '
        'the new value (select: $select)',
        (tester) async {
          // Arrange
          final key = GlobalKey<_ParentNotifyingDuringBuildState>();
          await tester.pumpWidget(
            Provider(
              create: (_) => _ValuesNotifier(),
              builder: (context, provider, child) => Center(
                child: _ParentNotifyingDuringBuild(
                  key: key,
                  child: () => ProviderPaint<_ValuesNotifier>(
                    select: select ? (p) => p.state.v : null,
                    size: const Size(10, 10),
                    painter: _identicalPainterOfV,
                  ),
                ),
              ),
            ),
          );

          // Assert
          expect(_painted.last, 0);

          // Act
          key.currentState!.rebuildAndInc();
          await tester.pump();
          await tester.pumpAndSettle();

          // Assert
          final n = tester
              .element(find.byType(_ParentNotifyingDuringBuild))
              .read<_ValuesNotifier>();
          expect(n.state.v, 1);
          expect(_painted.last, 1, reason: 'the canvas shows a stale value');
        },
      );

      testWidgets(
        'rebuilt by itself while notifies were skipped, paints the latest '
        'value (select: $select)',
        (tester) async {
          // Arrange
          final painted = <int>[];
          final n = _ValuesNotifier();
          await tester.pumpWidget(
            Provider.value(
              value: n,
              builder: (context, provider, child) => Center(
                child: ProviderPaint<_ValuesNotifier>(
                  select: select ? (p) => p.state.list[1] : null,
                  size: const Size(10, 10),
                  painter: (provider, canvas, size) => painted.add(
                    provider.state.list.length > 1
                        ? provider.state.list[1]
                        : -1,
                  ),
                ),
              ),
            ),
          );

          // Assert
          expect(painted.last, 3);

          // Act
          if (select) {
            _notifyWithThrowingSelectThenNotifyWhileDirty(n);
          } else {
            _markDirtyThenNotify(tester: tester, n: n);
          }
          await tester.pumpAndSettle();

          // Assert
          expect(painted.last, 7, reason: 'the canvas shows a stale value');
        },
      );
    }

    testWidgets(
      'rebuilt by its parent with a notify that changes an unselected value, '
      'does not repaint',
      (tester) async {
        // Arrange
        final painted = _painted;
        final n = _ValuesNotifier();
        final key = GlobalKey<_ParentNotifyingDuringBuildState>();
        await tester.pumpWidget(
          Provider.value(
            value: n,
            builder: (context, provider, child) => Center(
              child: _ParentNotifyingDuringBuild(
                key: key,
                child: () => ProviderPaint<_ValuesNotifier>(
                  select: (p) => p.state.list,
                  size: const Size(10, 10),
                  painter: _identicalPainterOfV,
                ),
              ),
            ),
          ),
        );

        // Assert
        expect(painted, hasLength(1));

        // Act
        key.currentState!.rebuildAndInc();
        await tester.pumpAndSettle();

        // Assert
        expect(painted, hasLength(1));
      },
    );
  });
}
