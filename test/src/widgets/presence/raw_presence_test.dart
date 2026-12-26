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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const Key _childKey = Key('child');
const Widget _child = SizedBox(key: _childKey, width: 100, height: 40);
const Duration _step = Duration(milliseconds: 100);

const MotionFacet _fadeAndGrow = MotionFacet(
  appear: TimingMotion(duration: _step),
  appearFrom: TransitionValues(opacity: 0, scale: 0.5),
  disappear: TimingMotion(duration: _step),
  disappearTo: TransitionValues(opacity: 0, scale: 0.5),
);

Future<void> _pump({required WidgetTester tester, required Widget widget, bool isMotionReduced = false}) =>
    tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(size: const Size(400, 600), disableAnimations: isMotionReduced),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(child: widget),
        ),
      ),
    );

Finder _posed(Type type) => find.descendant(of: find.byType(RawPresence).first, matching: find.byType(type)).first;

double _opacity(WidgetTester tester) => tester.widget<Opacity>(_posed(Opacity)).opacity;

double _scale(WidgetTester tester) => tester.widget<Transform>(_posed(Transform)).transform.entry(0, 0);

void main() {
  group('RawPresence', () {
    testWidgets('comes in from appearFrom along appear', (tester) async {
      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, child: _child),
      );
      final start = _opacity(tester);
      final startScale = _scale(tester);
      await tester.pump(_step ~/ 2);
      final half = _opacity(tester);
      await tester.pump(_step);

      // Assert
      expect(start, 0);
      expect(startScale, closeTo(0.5, 0.001));
      expect(half, closeTo(0.5, 0.01));
      expect(_opacity(tester), 1);
      expect(_scale(tester), closeTo(1, 0.001));
    });

    testWidgets('plays disappear once hidden, then leaves and says so', (tester) async {
      // Arrange
      var hidden = 0;
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, child: _child),
      );
      await tester.pump(_step);

      // Act
      await _pump(
        tester: tester,
        widget: RawPresence(motion: _fadeAndGrow, isShown: false, onHidden: () => hidden++, child: _child),
      );
      await tester.pump(_step ~/ 2);
      final half = _opacity(tester);
      final isStillThere = find.byKey(_childKey).evaluate().isNotEmpty;
      await tester.pump(_step);
      await tester.pump();

      // Assert
      expect(half, closeTo(0.5, 0.01));
      expect(isStillThere, isTrue);
      expect(find.byKey(_childKey), findsNothing);
      expect(hidden, 1);
    });

    testWidgets('ignores taps while it leaves', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, child: _child),
      );
      await tester.pump(_step);

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, isShown: false, child: _child),
      );
      await tester.pump(_step ~/ 2);

      // Assert
      expect(tester.widget<IgnorePointer>(_posed(IgnorePointer)).ignoring, isTrue);
    });

    testWidgets('comes back from where it is when shown again while it leaves', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, child: _child),
      );
      await tester.pump(_step);
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, isShown: false, child: _child),
      );
      await tester.pump(_step ~/ 2);

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, child: _child),
      );
      final resumed = _opacity(tester);
      await tester.pump(_step);

      // Assert
      expect(resumed, closeTo(0.5, 0.01));
      expect(_opacity(tester), 1);
    });

    testWidgets('comes in again from appearFrom once shown after it left', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, isShown: false, child: _child),
      );
      final isHiddenAtFirst = find.byKey(_childKey).evaluate().isEmpty;

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, child: _child),
      );
      final start = _opacity(tester);
      await tester.pump(_step);

      // Assert
      expect(isHiddenAtFirst, isTrue);
      expect(start, 0);
      expect(_opacity(tester), 1);
    });

    testWidgets('shows and hides at once with no motion', (tester) async {
      // Arrange
      var hidden = 0;
      await _pump(
        tester: tester,
        widget: const RawPresence(child: _child),
      );
      final isShownAtOnce = find.byKey(_childKey).evaluate().isNotEmpty;

      // Act
      await _pump(
        tester: tester,
        widget: RawPresence(isShown: false, onHidden: () => hidden++, child: _child),
      );
      await tester.pump();

      // Assert
      expect(isShownAtOnce, isTrue);
      expect(find.descendant(of: find.byType(RawPresence), matching: find.byType(Opacity)), findsNothing);
      expect(find.byKey(_childKey), findsNothing);
      expect(hidden, 1);
    });

    testWidgets('fades in when appear has no appearFrom, and fades out when disappear has no disappearTo', (
      tester,
    ) async {
      // Arrange
      const motion = MotionFacet(
        appear: TimingMotion(duration: _step),
        disappear: TimingMotion(duration: _step),
      );

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: motion, child: _child),
      );
      final start = _opacity(tester);
      final startScale = _scale(tester);
      await tester.pump(_step);
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: motion, isShown: false, child: _child),
      );
      await tester.pump(_step ~/ 2);

      // Assert
      expect(start, 0);
      expect(startScale, 1);
      expect(_opacity(tester), closeTo(0.5, 0.01));
    });

    testWidgets('waits its index times the stagger before it comes in', (tester) async {
      // Arrange
      const motion = MotionFacet(
        appear: TimingMotion(duration: _step),
        stagger: _step,
      );

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: motion, index: 2, child: _child),
      );
      await tester.pump(_step * 1.5);
      final waiting = _opacity(tester);
      await tester.pump(_step);
      final half = _opacity(tester);
      await tester.pump(_step);

      // Assert
      expect(waiting, 0);
      expect(half, closeTo(0.5, 0.01));
      expect(_opacity(tester), 1);
    });

    testWidgets('comes in along a spring, after its delay', (tester) async {
      // Arrange
      const motion = MotionFacet(
        appear: SpringMotion(duration: Duration(milliseconds: 300), delay: _step),
        stagger: _step,
      );

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: motion, index: 1, child: _child),
      );
      await tester.pump(_step);
      final waiting = _opacity(tester);
      await tester.pump(_step * 3);
      final moving = _opacity(tester);
      await tester.pumpAndSettle();

      // Assert
      expect(waiting, 0);
      expect(moving, greaterThan(0));
      expect(_opacity(tester), 1);
    });

    testWidgets('moves, turns and blurs from appearFrom, following the reading direction', (tester) async {
      // Arrange
      const motion = MotionFacet(
        appear: TimingMotion(duration: _step),
        appearFrom: TransitionValues(
          offset: AdaptiveOffset(dx: 0.5, dy: 0, isFractional: true, isDirectional: true),
          rotationTurns: 0.25,
          blur: 4,
        ),
      );

      // Act
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.rtl,
          child: Center(
            child: RawPresence(motion: motion, child: _child),
          ),
        ),
      );
      final translation = tester.widget<FractionalTranslation>(_posed(FractionalTranslation)).translation;
      final isBlurred = tester.widget<ImageFiltered>(_posed(ImageFiltered)).enabled;
      final turned = tester.widget<Transform>(_posed(Transform)).transform.entry(0, 0);
      await tester.pump(_step);

      // Assert
      expect(translation, const Offset(-0.5, 0));
      expect(isBlurred, isTrue);
      expect(turned, closeTo(0, 0.001));
      expect(tester.widget<FractionalTranslation>(_posed(FractionalTranslation)).translation, Offset.zero);
      expect(tester.widget<ImageFiltered>(_posed(ImageFiltered)).enabled, isFalse);
    });

    testWidgets('moves by logical pixels from an offset that is not fractional', (tester) async {
      // Arrange
      const motion = MotionFacet(
        appear: TimingMotion(duration: _step),
        appearFrom: TransitionValues(offset: AdaptiveOffset(dx: 0, dy: 20)),
      );

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: motion, child: _child),
      );

      // Assert
      expect(tester.widget<Transform>(_posed(Transform)).transform.getTranslation().y, 20);
    });

    testWidgets('shows and hides at once when the system asks for less motion', (tester) async {
      // Arrange
      var hidden = 0;

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, child: _child),
        isMotionReduced: true,
      );
      final shown = _opacity(tester);
      await _pump(
        tester: tester,
        widget: RawPresence(motion: _fadeAndGrow, isShown: false, onHidden: () => hidden++, child: _child),
        isMotionReduced: true,
      );
      await tester.pump();

      // Assert
      expect(shown, 1);
      expect(find.byKey(_childKey), findsNothing);
      expect(hidden, 1);
    });

    testWidgets('only fades, with no stagger, when the system asks for less motion and reducedMotion is fade', (
      tester,
    ) async {
      // Arrange
      final motion = _fadeAndGrow.copyWith(reducedMotion: () => ReducedMotion.fade, stagger: () => _step);

      // Act
      await _pump(
        tester: tester,
        widget: RawPresence(motion: motion, index: 3, child: _child),
        isMotionReduced: true,
      );
      final startScale = _scale(tester);
      await tester.pump(_step ~/ 2);

      // Assert
      expect(startScale, 1);
      expect(_opacity(tester), closeTo(0.5, 0.01));
    });

    testWidgets('keeps its motion when the system asks for less, once it is essential', (tester) async {
      // Arrange
      final motion = _fadeAndGrow.copyWith(isEssential: () => true);

      // Act
      await _pump(
        tester: tester,
        widget: RawPresence(motion: motion, child: _child),
        isMotionReduced: true,
      );

      // Assert
      expect(_scale(tester), closeTo(0.5, 0.001));
    });

    testWidgets('a surface whose style sets appear comes in by itself', (tester) async {
      // Arrange
      const style = SurfaceStyle(motion: _fadeAndGrow);

      // Act
      await _pump(
        tester: tester,
        widget: const RawSurface(style: style, child: _child),
      );
      final start = _opacity(tester);
      await tester.pump(_step);

      // Assert
      expect(start, 0);
      expect(_opacity(tester), 1);
    });

    testWidgets('a surface with no appear nor disappear is not wrapped', (tester) async {
      // Act
      await _pump(
        tester: tester,
        widget: const RawSurface(style: SurfaceStyle(), child: _child),
      );

      // Assert
      expect(find.byType(RawPresence), findsNothing);
    });

    testWidgets('a presence with no motion waits for the going of the surfaces inside it', (tester) async {
      // Arrange
      var hidden = 0;
      const surface = RawSurface(
        style: SurfaceStyle(motion: _fadeAndGrow),
        child: _child,
      );
      await _pump(
        tester: tester,
        widget: const RawPresence(child: surface),
      );
      await tester.pump(_step);

      // Act
      await _pump(
        tester: tester,
        widget: RawPresence(isShown: false, onHidden: () => hidden++, child: surface),
      );
      await tester.pump(_step ~/ 2);
      final half = _opacityIn(tester: tester, presence: find.byType(RawPresence).last);
      final hiddenHalfway = hidden;
      await tester.pump(_step);
      await tester.pump();

      // Assert
      expect(half, closeTo(0.5, 0.01));
      expect(hiddenHalfway, 0);
      expect(find.byKey(_childKey), findsNothing);
      expect(hidden, 1);
    });

    testWidgets('a surface inside a presence that moves follows it and does not move twice', (tester) async {
      // Arrange
      const surface = RawSurface(
        style: SurfaceStyle(motion: _fadeAndGrow),
        child: _child,
      );

      // Act
      await _pump(
        tester: tester,
        widget: const RawPresence(motion: _fadeAndGrow, child: surface),
      );
      await tester.pump(_step ~/ 2);

      // Assert
      expect(_opacity(tester), closeTo(0.5, 0.01));
      expect(
        find.descendant(of: find.byType(RawPresence).last, matching: find.byType(FractionalTranslation)),
        findsNothing,
      );
    });
    testWidgets('a presence inside one that moves hides its child at once', (tester) async {
      // Arrange
      var hidden = 0;
      await _pump(
        tester: tester,
        widget: const RawPresence(
          motion: _fadeAndGrow,
          child: RawPresence(motion: _fadeAndGrow, child: _child),
        ),
      );
      await tester.pump(_step);

      // Act
      await _pump(
        tester: tester,
        widget: RawPresence(
          motion: _fadeAndGrow,
          child: RawPresence(motion: _fadeAndGrow, isShown: false, onHidden: () => hidden++, child: _child),
        ),
      );
      await tester.pump();

      // Assert
      expect(find.byKey(_childKey), findsNothing);
      expect(hidden, 1);
    });
  });

  group('RawPresenceList', () {
    Widget list({required List<int> ids, MotionFacet? motion}) => RawPresenceList(
      motion: motion,
      builder: (_, children) => Column(mainAxisSize: MainAxisSize.min, children: children),
      children: ids.map<Widget>((id) => SizedBox(key: ValueKey<int>(id), width: 10, height: 10)).toList(),
    );

    const motion = MotionFacet(
      appear: TimingMotion(duration: _step),
      disappear: TimingMotion(duration: _step),
      stagger: _step,
    );

    double opacityOf({required WidgetTester tester, required int id}) => tester
        .widget<Opacity>(find.ancestor(of: find.byKey(ValueKey<int>(id)), matching: find.byType(Opacity)).first)
        .opacity;

    testWidgets('brings its children in one after the other', (tester) async {
      // Act
      await _pump(
        tester: tester,
        widget: list(ids: <int>[1, 2, 3], motion: motion),
      );
      await tester.pump(_step);
      final first = opacityOf(tester: tester, id: 1);
      final second = opacityOf(tester: tester, id: 2);
      final third = opacityOf(tester: tester, id: 3);
      await tester.pump(_step * 2);

      // Assert
      expect(first, 1);
      expect(second, 0);
      expect(third, 0);
      expect(opacityOf(tester: tester, id: 3), 1);
    });

    testWidgets('keeps a child taken away in its place while it leaves, then drops it', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        widget: list(ids: <int>[1, 2, 3], motion: motion),
      );
      await tester.pumpAndSettle();

      // Act
      await _pump(
        tester: tester,
        widget: list(ids: <int>[1, 3], motion: motion),
      );
      await tester.pump(_step ~/ 2);
      final order = <Key?>[
        for (final element in find.byType(SizedBox).evaluate())
          if (element.widget.key is ValueKey<int>) element.widget.key,
      ];
      final leaving = opacityOf(tester: tester, id: 2);
      await tester.pump(_step);
      await tester.pump();

      // Assert
      expect(order, const <Key>[ValueKey<int>(1), ValueKey<int>(2), ValueKey<int>(3)]);
      expect(leaving, closeTo(0.5, 0.01));
      expect(find.byKey(const ValueKey<int>(2)), findsNothing);
      expect(find.byType(RawPresence), findsNWidgets(2));
    });

    testWidgets('brings a child added later in at once, with no wait for its place', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        widget: list(ids: <int>[1, 2], motion: motion),
      );
      await tester.pumpAndSettle();

      // Act
      await _pump(
        tester: tester,
        widget: list(ids: <int>[3, 1, 2, 4], motion: motion),
      );
      await tester.pump(_step ~/ 2);

      // Assert
      expect(opacityOf(tester: tester, id: 3), closeTo(0.5, 0.01));
      expect(opacityOf(tester: tester, id: 4), 0);
      expect(opacityOf(tester: tester, id: 1), 1);
    });

    testWidgets('keeps its children when they change order', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        widget: list(ids: <int>[1, 2, 3]),
      );

      // Act
      await _pump(
        tester: tester,
        widget: list(ids: <int>[3, 1, 2]),
      );

      // Assert
      final order = <Key?>[
        for (final element in find.byType(SizedBox).evaluate())
          if (element.widget.key is ValueKey<int>) element.widget.key,
      ];
      expect(order, const <Key>[ValueKey<int>(3), ValueKey<int>(1), ValueKey<int>(2)]);
    });

    testWidgets('brings a child back that was leaving', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        widget: list(ids: <int>[1, 2], motion: motion),
      );
      await tester.pumpAndSettle();
      await _pump(
        tester: tester,
        widget: list(ids: <int>[1], motion: motion),
      );
      await tester.pump(_step ~/ 2);

      // Act
      await _pump(
        tester: tester,
        widget: list(ids: <int>[1, 2], motion: motion),
      );
      await tester.pumpAndSettle();

      // Assert
      expect(opacityOf(tester: tester, id: 2), 1);
    });

    testWidgets('lets surfaces play their own motion one after the other with a list that only staggers', (
      tester,
    ) async {
      // Arrange
      const surfaceMotion = MotionFacet(appear: TimingMotion(duration: _step));

      // Act
      await _pump(
        tester: tester,
        widget: RawPresenceList(
          motion: const MotionFacet(stagger: _step),
          builder: (_, children) => Column(mainAxisSize: MainAxisSize.min, children: children),
          children: const <Widget>[
            RawSurface(
              key: ValueKey<int>(1),
              style: SurfaceStyle(motion: surfaceMotion),
              child: _child,
            ),
            RawSurface(
              key: ValueKey<int>(2),
              style: SurfaceStyle(motion: surfaceMotion),
              child: _child,
            ),
          ],
        ),
      );
      await tester.pump(_step ~/ 2);

      // Assert
      expect(_opacityIn(tester: tester, presence: find.byType(RawPresence).at(1)), closeTo(0.5, 0.01));
      expect(_opacityIn(tester: tester, presence: find.byType(RawPresence).at(3)), 0);
    });
  });

  group('sizeChange', () {
    testWidgets('a surface moves to its new size along sizeChange', (tester) async {
      // Arrange
      const style = SurfaceStyle(
        motion: MotionFacet(sizeChange: TimingMotion(duration: _step)),
      );
      await _pump(
        tester: tester,
        widget: const RawSurface(style: style, child: SizedBox(width: 100, height: 40)),
      );

      // Act
      await _pump(
        tester: tester,
        widget: const RawSurface(style: style, child: SizedBox(width: 200, height: 40)),
      );
      await tester.pump(_step ~/ 2);
      final half = tester.getSize(find.byType(AnimatedSize)).width;
      await tester.pump(_step);

      // Assert
      expect(half, closeTo(150, 1));
      expect(tester.getSize(find.byType(AnimatedSize)).width, 200);
    });

    testWidgets('a surface takes its new size at once when the system asks for less motion', (tester) async {
      // Arrange
      const style = SurfaceStyle(motion: MotionFacet(sizeChange: SpringMotion()));
      await _pump(
        tester: tester,
        widget: const RawSurface(style: style, child: SizedBox(width: 100, height: 40)),
        isMotionReduced: true,
      );

      // Act
      await _pump(
        tester: tester,
        widget: const RawSurface(style: style, child: SizedBox(width: 200, height: 40)),
        isMotionReduced: true,
      );
      await tester.pump();

      // Assert
      expect(tester.getSize(find.byType(RawSurface)).width, 200);
    });

    testWidgets('a surface moves to its new size along a spring', (tester) async {
      // Arrange
      const style = SurfaceStyle(
        motion: MotionFacet(sizeChange: SpringMotion(duration: Duration(milliseconds: 300))),
      );
      await _pump(
        tester: tester,
        widget: const RawSurface(style: style, child: SizedBox(width: 100, height: 40)),
      );

      // Act
      await _pump(
        tester: tester,
        widget: const RawSurface(style: style, child: SizedBox(width: 200, height: 40)),
      );
      await tester.pump(const Duration(milliseconds: 100));
      final moving = tester.getSize(find.byType(AnimatedSize)).width;
      await tester.pumpAndSettle();

      // Assert
      expect(moving, inExclusiveRange(100, 200));
      expect(tester.getSize(find.byType(AnimatedSize)).width, 200);
    });
  });
}

double _opacityIn({required WidgetTester tester, required Finder presence}) =>
    tester.widget<Opacity>(find.descendant(of: presence, matching: find.byType(Opacity)).first).opacity;
