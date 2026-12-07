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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _ltr(Widget child) =>
    Directionality(textDirection: TextDirection.ltr, child: child);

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

double _opacityOf(WidgetTester tester) => tester
    .renderObject<RenderAnimatedOpacity>(find.byType(FadeTransition))
    .opacity
    .value;

void main() {
  group('render bindings, found by the fuzz', () {
    testWidgets(
      'after a build that threw, an evaluation rebuilds instead of updating '
      'a render object that is not shown',
      (tester) async {
        // Arrange
        final n = _ValuesNotifier();
        final painted = <int>[];
        await tester.pumpWidget(
          _ltr(
            Provider.value(
              value: n,
              builder: (context, provider, child) => Column(
                children: [
                  ProviderOpacity<_ValuesNotifier>(
                    opacity: (p) => p.state.list[1] / 10,
                    child: const SizedBox(width: 1, height: 1),
                  ),
                  ProviderPaint<_ValuesNotifier>(
                    select: (p) => p.state.list[1],
                    size: const Size(1, 1),
                    painter: (provider, canvas, size) =>
                        painted.add(provider.state.list[1]),
                  ),
                ],
              ),
            ),
          ),
        );

        // Act
        n.setList([]);
        await tester.pump();

        // Assert
        expect(
          tester.takeException(),
          isNotNull,
          reason: 'both throw and show an ErrorWidget',
        );
        expect(find.byType(FadeTransition), findsNothing);
        expect(find.byType(CustomPaint), findsNothing);

        // Act
        await tester.pump();
        n.setList([1, 4]);
        await tester.pump();

        // Assert
        expect(_opacityOf(tester), closeTo(0.4, 1e-9));
        expect(painted.last, 4);
      },
    );

    testWidgets(
      'ProviderPaint compares with the value it painted, even if the state '
      'changed without a notify before the paint',
      (tester) async {
        // Arrange
        final n = _ValuesNotifier();
        final key = GlobalKey<_ParentNotifyingDuringBuildState>();
        _painted.clear();
        await tester.pumpWidget(
          Provider.value(
            value: n,
            builder: (context, provider, child) => Center(
              child: _ParentNotifyingDuringBuild(
                key: key,
                child: () => ProviderPaint<_ValuesNotifier>(
                  select: (p) => p.state.v,
                  size: const Size(10, 10),
                  painter: _identicalPainterOfV,
                ),
              ),
            ),
          ),
        );
        n.inc();
        await tester.pump();

        // Act
        n.state.v = 2;
        tester.renderObject(find.byType(CustomPaint)).markNeedsPaint();
        await tester.pump();

        // Assert
        expect(_painted.last, 2);

        // Act
        n
          ..state.v = 0
          ..inc();
        await tester.pump();

        // Assert
        expect(_painted.last, 1, reason: '1 differs from the painted 2');
      },
    );

    testWidgets(
      'ProviderPaint with its select removed, then given again in the frame '
      'where the state goes back to the value selected before, repaints',
      (tester) async {
        // Arrange
        final n = _ValuesNotifier();
        _painted.clear();
        Widget app(bool select) => Provider.value(
          value: n,
          builder: (context, provider, child) => Center(
            child: ProviderPaint<_ValuesNotifier>(
              select: select ? (p) => p.state.v : null,
              size: const Size(10, 10),
              painter: _identicalPainterOfV,
            ),
          ),
        );
        await tester.pumpWidget(app(true));
        n.inc();
        await tester.pump();

        // Act
        await tester.pumpWidget(app(false));
        n.inc();
        await tester.pump();

        // Assert
        expect(_painted.last, 2, reason: 'painted without select');

        // Act
        n.state.v = 1;
        await tester.pumpWidget(app(true));

        // Assert
        expect(_painted.last, 1);
      },
    );
  });
}
