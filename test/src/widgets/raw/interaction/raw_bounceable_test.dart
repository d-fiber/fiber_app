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
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const Key _child = Key('child');

Future<void> _pump({required WidgetTester tester, required RawBounceable bounceable, bool isMotionReduced = false}) =>
    tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(size: const Size(400, 600), disableAnimations: isMotionReduced),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(child: bounceable),
        ),
      ),
    );

RawBounceable _bounceable({
  VoidCallback? onTap,
  VoidCallback? onTapDown,
  VoidCallback? onTapUp,
  VoidCallback? onLongPress,
  bool isEnabled = true,
  double scale = 0.96,
  Duration duration = const Duration(milliseconds: 100),
}) => RawBounceable(
  onTap: onTap,
  onTapDown: onTapDown,
  onTapUp: onTapUp,
  onLongPress: onLongPress,
  isEnabled: isEnabled,
  scale: scale,
  duration: duration,
  isHapticFeedbackOn: false,
  child: const ColoredBox(key: _child, color: Color(0xFF000000), child: SizedBox.square(dimension: 100)),
);

double _scaleOf(WidgetTester tester) => tester
    .widget<ScaleTransition>(find.ancestor(of: find.byKey(_child), matching: find.byType(ScaleTransition)))
    .scale
    .value;

/// Presses the child and holds it until the press shows and settles.
Future<TestGesture> _hold(WidgetTester tester) async {
  final gesture = await tester.startGesture(tester.getCenter(find.byKey(_child)));
  await tester.pump(kPressTimeout);
  await tester.pumpAndSettle();
  return gesture;
}

void main() {
  testWidgets('onTapDown and onTapUp are called without onTap', (tester) async {
    // Arrange
    final calls = <String>[];
    await _pump(
      tester: tester,
      bounceable: _bounceable(onTapDown: () => calls.add('down'), onTapUp: () => calls.add('up')),
    );

    // Act
    await tester.tap(find.byKey(_child));
    await tester.pumpAndSettle();

    // Assert
    expect(calls, <String>['down', 'up']);
  });

  testWidgets('a held press shrinks the child to its scale, and the release brings it back', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      bounceable: _bounceable(onTap: () {}, scale: 0.9),
    );

    // Act
    final gesture = await _hold(tester);
    final held = _scaleOf(tester);
    await gesture.up();
    await tester.pumpAndSettle();

    // Assert
    expect(held, 0.9);
    expect(_scaleOf(tester), 1);
  });

  testWidgets('shrinks in the duration it is given', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      bounceable: _bounceable(onTap: () {}, duration: const Duration(milliseconds: 400)),
    );
    final gesture = await tester.startGesture(tester.getCenter(find.byKey(_child)));
    await tester.pump(kPressTimeout);

    // Act
    await tester.pump(const Duration(milliseconds: 200));
    final halfway = _scaleOf(tester);
    await tester.pump(const Duration(milliseconds: 200));
    final bottom = _scaleOf(tester);
    await gesture.up();
    await tester.pumpAndSettle();

    // Assert
    expect(halfway, inExclusiveRange(0.96, 1));
    expect(bottom, 0.96);
  });

  testWidgets('a quick tap runs onTap and bounces back to rest', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      bounceable: _bounceable(onTap: () => taps++),
    );

    // Act
    await tester.tap(find.byKey(_child));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    final moving = _scaleOf(tester);
    await tester.pumpAndSettle();

    // Assert
    expect(taps, 1);
    expect(moving, lessThan(1));
    expect(_scaleOf(tester), 1);
  });

  testWidgets('a long press calls onLongPress and ends at rest', (tester) async {
    // Arrange
    var longPresses = 0;
    await _pump(
      tester: tester,
      bounceable: _bounceable(onLongPress: () => longPresses++),
    );

    // Act
    await tester.longPress(find.byKey(_child));
    await tester.pumpAndSettle();

    // Assert
    expect(longPresses, 1);
    expect(_scaleOf(tester), 1);
  });

  testWidgets('without callbacks the child ignores presses and keeps its size', (tester) async {
    // Arrange
    await _pump(tester: tester, bounceable: _bounceable());

    // Act
    final gesture = await _hold(tester);
    final held = _scaleOf(tester);
    await gesture.up();

    // Assert
    expect(held, 1);
  });

  testWidgets('a disabled child fades, keeps its size and runs nothing', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      bounceable: _bounceable(onTap: () => taps++, isEnabled: false),
    );

    // Act
    final gesture = await _hold(tester);
    final held = _scaleOf(tester);
    await gesture.up();
    await tester.pumpAndSettle();

    // Assert
    expect(held, 1);
    expect(taps, 0);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.5);
  });

  testWidgets('keeps its size when the system asks for less motion, and still runs onTap', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      bounceable: _bounceable(onTap: () => taps++),
      isMotionReduced: true,
    );

    // Act
    final gesture = await _hold(tester);
    final held = _scaleOf(tester);
    await gesture.up();
    await tester.pumpAndSettle();

    // Assert
    expect(held, 1);
    expect(taps, 1);
  });

  testWidgets('shows a hand on a computer, and the disabled cursor it is given once disabled', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      bounceable: _bounceable(onTap: () {}),
    );
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(tester.getCenter(find.byKey(_child)));
    await tester.pump();
    final enabled = RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1);

    // Act
    await _pump(
      tester: tester,
      bounceable: RawBounceable(
        onTap: () {},
        isEnabled: false,
        disabledCursor: SystemMouseCursors.forbidden,
        child: const ColoredBox(key: _child, color: Color(0xFF000000), child: SizedBox.square(dimension: 100)),
      ),
    );
    await tester.pump();

    // Assert
    expect(enabled, SystemMouseCursors.click);
    expect(RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1), SystemMouseCursors.forbidden);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('handles no mouse and no cursor on a phone', (tester) async {
    // Act
    await _pump(
      tester: tester,
      bounceable: _bounceable(onTap: () {}),
    );

    // Assert
    expect(find.descendant(of: find.byType(RawBounceable), matching: find.byType(MouseRegion)), findsNothing);
  }, variant: TargetPlatformVariant.mobile());

  testWidgets('a style gives the scale and the pace of its first scale feedback', (tester) async {
    // Arrange
    const style = SurfaceStyle(
      feedback: FeedbackFacet(
        effects: <FeedbackEffect>[
          ScaleFeedback(
            scale: 0.5,
            motion: MotionSpec.timing(duration: Duration(milliseconds: 200), curve: Easing.linear),
          ),
        ],
      ),
    );
    await _pump(
      tester: tester,
      bounceable: RawBounceable(
        onTap: () {},
        isHapticFeedbackOn: false,
        style: style,
        child: const ColoredBox(key: _child, color: Color(0xFF000000), child: SizedBox.square(dimension: 100)),
      ),
    );

    // Act
    final gesture = await tester.startGesture(tester.getCenter(find.byKey(_child)));
    await tester.pump(kPressTimeout);
    await tester.pump(const Duration(milliseconds: 100));
    final halfway = _scaleOf(tester);
    await tester.pumpAndSettle();
    final bottom = _scaleOf(tester);
    await gesture.up();
    await tester.pumpAndSettle();

    // Assert
    expect(halfway, closeTo(0.75, 0.05));
    expect(bottom, 0.5);
  });

  testWidgets('a spring of the theme or a spring of its own gives the time of the bounce', (tester) async {
    // Arrange
    RawBounceable bounceable(MotionSpec motion) => RawBounceable(
      onTap: () {},
      isHapticFeedbackOn: false,
      style: SurfaceStyle(
        feedback: FeedbackFacet(effects: <FeedbackEffect>[ScaleFeedback(motion: motion)]),
      ),
      child: const ColoredBox(key: _child, color: Color(0xFF000000), child: SizedBox.square(dimension: 100)),
    );
    await _pump(tester: tester, bounceable: bounceable(const MotionSpec.themed(SpringToken.slowSpatial)));

    // Act
    final themed = tester.state<State<RawSurface>>(find.byType(RawSurface));
    final gesture = await tester.startGesture(tester.getCenter(find.byKey(_child)));
    await tester.pump(kPressTimeout);
    await tester.pumpAndSettle();
    await gesture.up();
    await tester.pumpAndSettle();
    await _pump(
      tester: tester,
      bounceable: bounceable(const MotionSpec.spring(duration: Duration(milliseconds: 300))),
    );

    // Assert
    expect(themed.mounted, isTrue);
    expect(_scaleOf(tester), 1);
  });
}
