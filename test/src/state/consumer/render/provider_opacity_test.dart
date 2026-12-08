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
  double opacity = 1;
  double progress = 0;
  int other = 0;
  List<double> items = [0.5, 0.5, 0.5];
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

  void setOpacity(double v) {
    state.opacity = v;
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

double _opacityOf({required WidgetTester tester, Finder? finder}) => tester
    .renderObject<RenderAnimatedOpacity>(finder ?? find.byType(FadeTransition))
    .opacity
    .value;

void main() {
  group('ProviderOpacity', () {
    testWidgets(
      'updates the layer without rebuilding nor repainting the child',
      (tester) async {
        // Arrange
        final p = _ProviderVisual()..state.opacity = 0.5;
        final builds = [0];
        final paints = [0];
        var reads = 0;
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderVisual>.value(
              value: p,
              builder: (context, provider, child) => Center(
                child: ProviderOpacity<_ProviderVisual>(
                  opacity: (p) {
                    reads++;
                    return p.state.opacity;
                  },
                  child: _BuildAndPaintProbe(builds: builds, paints: paints),
                ),
              ),
            ),
          ),
        );
        final fade = tester.widget(find.byType(FadeTransition));

        // Assert
        expect(_opacityOf(tester: tester), 0.5);
        expect(tester.layers.whereType<OpacityLayer>().single.alpha, 128);
        expect(builds[0], 1);
        expect(paints[0], 1);

        for (final v in [0.2, 0.7, 0.9]) {
          // Act
          p.setOpacity(v);
          await tester.pump();

          // Assert
          expect(_opacityOf(tester: tester), v);
          expect(
            tester.layers.whereType<OpacityLayer>().single.alpha,
            (v * 255).round(),
          );
        }

        // Assert
        expect(
          identical(tester.widget(find.byType(FadeTransition)), fade),
          isTrue,
          reason: 'not rebuilt',
        );
        expect(builds[0], 1);
        expect(paints[0], 1, reason: 'child not repainted');

        // Act
        final before = reads;
        p.touch();
        await tester.pump();

        // Assert
        expect(
          reads,
          before + 1,
          reason: 'a notify that does not change the opacity only reads it',
        );
        expect(
          tester.binding.hasScheduledFrame,
          isFalse,
          reason:
              'a notify that does not change the opacity schedules no frame',
        );

        // Act
        p.setOpacity(0);
        await tester.pump();

        // Assert
        expect(
          _opacityOf(tester: tester),
          0,
          reason: 'no layer, child not painted',
        );

        // Act
        p.setOpacity(1);
        await tester.pump();

        // Assert
        expect(_opacityOf(tester: tester), 1);
        expect(tester.layers.whereType<OpacityLayer>().single.alpha, 255);
        expect(builds[0], 1);
      },
    );

    testWidgets('a burst of notifies reads the opacity at most twice', (
      tester,
    ) async {
      // Arrange
      final p = _ProviderVisual();
      var reads = 0;
      await tester.pumpWidget(
        _ltr(
          Provider<_ProviderVisual>.value(
            value: p,
            builder: (context, provider, child) =>
                ProviderOpacity<_ProviderVisual>(
                  opacity: (p) {
                    reads++;
                    return p.state.opacity;
                  },
                  child: const SizedBox(),
                ),
          ),
        ),
      );
      reads = 0;

      // Act
      for (var i = 0; i < 100; i++) {
        p.setOpacity(i / 100);
      }
      await tester.pump();

      // Assert
      expect(reads, lessThanOrEqualTo(2));
      expect(_opacityOf(tester: tester), 0.99);
    });

    testWidgets(
      'while hidden by a disabled TickerMode the update is deferred, then '
      'applied when shown again',
      (tester) async {
        // Arrange
        final p = _ProviderVisual()..state.opacity = 0.5;
        var enabled = true;
        late StateSetter setOuter;
        var reads = 0;
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderVisual>.value(
              value: p,
              builder: (context, provider, child) => StatefulBuilder(
                builder: (context, set) {
                  setOuter = set;
                  return TickerMode(
                    enabled: enabled,
                    child: Column(
                      children: [
                        ProviderOpacity<_ProviderVisual>(
                          opacity: (p) {
                            reads++;
                            return p.state.opacity;
                          },
                          child: const SizedBox(width: 1, height: 1),
                        ),
                        ProviderOpacity<_ProviderVisual>(
                          key: const Key('always'),
                          updateWhenHidden: true,
                          opacity: (p) => p.state.opacity,
                          child: const SizedBox(width: 1, height: 1),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );
        setOuter(() => enabled = false);
        await tester.pump();
        reads = 0;

        // Act
        p.setOpacity(0.25);
        await tester.pump();
        p.setOpacity(0.3);
        await tester.pump();

        // Assert
        expect(reads, 0, reason: 'not evaluated while hidden');
        expect(
          _opacityOf(tester: tester, finder: find.byType(FadeTransition).first),
          0.5,
        );
        expect(
          _opacityOf(tester: tester, finder: find.byType(FadeTransition).last),
          0.3,
          reason: 'updateWhenHidden',
        );

        // Act
        setOuter(() => enabled = true);
        await tester.pump();

        // Assert
        expect(
          reads,
          inInclusiveRange(1, 2),
          reason:
              'read once when shown again, and maybe once more by the '
              'rebuild of the StatefulBuilder of this test',
        );
        expect(
          _opacityOf(tester: tester, finder: find.byType(FadeTransition).first),
          0.3,
        );
      },
    );

    testWidgets(
      'an instance swap and a dispose leave no listener, and a later notify '
      'does not throw',
      (tester) async {
        // Arrange
        final a = _ProviderVisual()..state.opacity = 0.2;
        final b = _ProviderVisual()..state.opacity = 0.8;
        Widget app(_ProviderVisual p) => _ltr(
          Provider<_ProviderVisual>.value(
            value: p,
            builder: (context, provider, child) =>
                ProviderOpacity<_ProviderVisual>(
                  opacity: (p) => p.state.opacity,
                  child: const SizedBox(),
                ),
          ),
        );

        // Act
        await tester.pumpWidget(app(a));

        // Assert
        expect(_opacityOf(tester: tester), 0.2);
        expect(a.listeners, 1);

        // Act
        await tester.pumpWidget(app(b));

        // Assert
        expect(_opacityOf(tester: tester), 0.8);
        expect(a.listeners, 0);
        expect(b.listeners, 1);

        // Act
        a.setOpacity(0.1);
        await tester.pump();

        // Assert
        expect(_opacityOf(tester: tester), 0.8);

        // Act
        b.setOpacity(0.6);
        await tester.pump();

        // Assert
        expect(_opacityOf(tester: tester), 0.6);

        // Act
        await tester.pumpWidget(const SizedBox());

        // Assert
        expect(b.listeners, 0);

        // Act
        b.setOpacity(0.1);
        await tester.pump();
      },
    );

    testWidgets('finds a notifier exposed by ProviderStateNotifier.value', (
      tester,
    ) async {
      // Arrange
      final p = _ProviderVisual()..state.opacity = 0.4;
      await tester.pumpWidget(
        _ltr(
          ProviderStateNotifier<_ProviderVisual>.value(
            value: p,
            child: ProviderOpacity<_ProviderVisual>(
              opacity: (p) => p.state.opacity,
              child: const SizedBox(),
            ),
          ),
        ),
      );

      // Assert
      expect(_opacityOf(tester: tester), 0.4);

      // Act
      p.setOpacity(0.6);
      await tester.pump();

      // Assert
      expect(_opacityOf(tester: tester), 0.6);
    });

    testWidgets('notifies while building and laying out do not throw', (
      tester,
    ) async {
      // Arrange
      final p = _ProviderVisual();
      var notifyInLayout = false;
      var notifyInBuild = false;
      late StateSetter setOuter;
      await tester.pumpWidget(
        _ltr(
          Provider<_ProviderVisual>.value(
            value: p,
            builder: (context, provider, child) => StatefulBuilder(
              builder: (context, set) {
                setOuter = set;
                if (notifyInBuild) {
                  notifyInBuild = false;
                  p.setOpacity(0.3);
                }
                return LayoutBuilder(
                  builder: (context, constraints) {
                    if (notifyInLayout) {
                      notifyInLayout = false;
                      p.setOpacity(0.7);
                    }
                    return ProviderOpacity<_ProviderVisual>(
                      opacity: (p) => p.state.opacity,
                      child: const SizedBox(),
                    );
                  },
                );
              },
            ),
          ),
        ),
      );

      // Act
      setOuter(() => notifyInBuild = true);
      await tester.pump();
      await tester.pump();

      // Assert
      expect(_opacityOf(tester: tester), 0.3);

      // Act
      setOuter(() => notifyInLayout = true);
      await tester.pump();
      await tester.pump();

      // Assert
      expect(_opacityOf(tester: tester), 0.7);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'an opacity that throws for a row removed by a rebuilding ancestor does '
      'not throw',
      (tester) async {
        // Arrange
        final p = _ProviderVisual();
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderVisual>.value(
              value: p,
              builder: (context, provider, child) =>
                  ProviderBuilder<_ProviderVisual>(
                    select: (p) => p.state.items.length,
                    builder: (p) => Column(
                      children: [
                        for (var i = 0; i < p.state.items.length; i++)
                          ProviderOpacity<_ProviderVisual>(
                            opacity: (p) => p.state.items[i],
                            child: const SizedBox(width: 1, height: 1),
                          ),
                      ],
                    ),
                  ),
            ),
          ),
        );

        // Assert
        expect(find.byType(FadeTransition), findsNWidgets(3));

        // Act
        p.state.items = [0.2];
        p.notifyListeners();
        await tester.pump();

        // Assert
        expect(tester.takeException(), isNull);
        expect(find.byType(FadeTransition), findsOneWidget);
        expect(_opacityOf(tester: tester), 0.2);
      },
    );

    testWidgets(
      'gives the same values as an Opacity in a ProviderBuilder over 500 '
      'random steps',
      (tester) async {
        // Arrange
        final random = Random(42);
        final p = _ProviderVisual();
        var enabled = true;
        late StateSetter setOuter;
        await tester.pumpWidget(
          _ltr(
            Provider<_ProviderVisual>.value(
              value: p,
              builder: (context, provider, child) => StatefulBuilder(
                builder: (context, set) {
                  setOuter = set;
                  return TickerMode(
                    enabled: enabled,
                    child: Column(
                      children: [
                        ProviderBuilder<_ProviderVisual>(
                          select: (p) => p.state.opacity,
                          builder: (p) => Opacity(
                            opacity: p.state.opacity,
                            child: const SizedBox(),
                          ),
                        ),
                        ProviderOpacity<_ProviderVisual>(
                          opacity: (p) => p.state.opacity,
                          child: const SizedBox(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );

        for (var step = 0; step < 500; step++) {
          // Act
          final notifies = random.nextInt(4);
          for (var n = 0; n < notifies; n++) {
            if (random.nextBool()) {
              p.setOpacity(random.nextInt(11) / 10);
            } else {
              p.touch();
            }
          }
          if (random.nextInt(10) == 0) {
            setOuter(() => enabled = !enabled);
          }
          await tester.pump();
          if (random.nextInt(3) == 0) {
            await tester.pump();
          }

          // Assert
          final reference = tester
              .renderObject<RenderOpacity>(find.byType(Opacity))
              .opacity;
          expect(_opacityOf(tester: tester), reference, reason: 'step $step');
          if (enabled) {
            expect(reference, p.state.opacity, reason: 'step $step');
          }
        }
      },
    );
  });

  group('ProviderOpacity rebuilt while notifies are pending', () {
    testWidgets(
      'rebuilt by its parent in the frame of a notify during build, shows the '
      'new value',
      (tester) async {
        // Arrange
        final key = GlobalKey<_ParentNotifyingDuringBuildState>();
        await tester.pumpWidget(
          _ltr(
            Provider(
              create: (_) => _ValuesNotifier(),
              builder: (context, provider, child) =>
                  _ParentNotifyingDuringBuild(
                    key: key,
                    child: () => ProviderOpacity<_ValuesNotifier>(
                      opacity: (p) => p.state.v / 10,
                      child: const SizedBox(),
                    ),
                  ),
            ),
          ),
        );

        // Assert
        expect(_opacityOf(tester: tester), 0);

        // Act
        key.currentState!.rebuildAndInc();
        await tester.pump();
        await tester.pumpAndSettle();

        // Assert
        expect(_opacityOf(tester: tester), closeTo(0.1, 1e-9));
      },
    );

    testWidgets(
      'rebuilt by itself while notifies were skipped, shows the latest value',
      (tester) async {
        // Arrange
        final n = _ValuesNotifier();
        await tester.pumpWidget(
          _ltr(
            Provider.value(
              value: n,
              builder: (context, provider, child) =>
                  ProviderOpacity<_ValuesNotifier>(
                    opacity: (p) => p.state.list[1] / 10,
                    child: const SizedBox(),
                  ),
            ),
          ),
        );

        // Assert
        expect(_opacityOf(tester: tester), closeTo(0.3, 1e-9));

        // Act
        n
          ..setList([])
          ..setList([5, 7]);
        await tester.pumpAndSettle();

        // Assert
        expect(
          tester.takeException(),
          isNull,
          reason:
              'the opacity that throws marks it dirty, the next notify is '
              'skipped and the rebuild reads the latest value',
        );
        expect(_opacityOf(tester: tester), closeTo(0.7, 1e-9));

        // Act
        tester
            .element(find.byType(ProviderOpacity<_ValuesNotifier>))
            .markNeedsBuild();
        n.setList([5, 2]);
        await tester.pumpAndSettle();

        // Assert
        expect(_opacityOf(tester: tester), closeTo(0.2, 1e-9));
      },
    );
  });
}
