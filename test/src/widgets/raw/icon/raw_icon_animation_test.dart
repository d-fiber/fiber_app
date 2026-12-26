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
import 'package:fiber_app/src/widgets/raw/icon/icon_particles_painter.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Icons;

const IconGlyph _heart = IconGlyph(data: Icons.favorite_border, scale: 1);

const IconGlyph _heartFill = IconGlyph(data: Icons.favorite, scale: 1);

const Color _red = Color(0xFFFF0000);

const Duration _duration = Duration(milliseconds: 300);

/// The icon [icon] with [animation], played by [animateOn], under a system
/// that asks for less motion when [isMotionReduced].
Future<void> _pump({
  required WidgetTester tester,
  required IconAnimation? animation,
  Object? animateOn,
  IconGlyph icon = _heart,
  bool isMotionReduced = false,
}) => tester.pumpWidget(
  MediaQuery(
    data: MediaQueryData(disableAnimations: isMotionReduced),
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: RawIcon(icon: icon, size: 24, color: _red, animation: animation, animateOn: animateOn),
      ),
    ),
  ),
);

/// The transforms the icon draws with: the glyph alone at rest, the motion
/// around it while it plays.
Finder get _transforms => find.descendant(of: find.byType(RawIcon), matching: find.byType(Transform));

/// The scale of the motion of the icon.
double _motionScaleOf(WidgetTester tester) => tester.widget<Transform>(_transforms.first).transform.entry(0, 0);

/// The glyph the icon shows.
IconData? _glyphOf(WidgetTester tester) => tester.widget<Icon>(find.byType(Icon)).icon;

/// The burst painted behind the icon, if any.
Finder get _burst =>
    find.byWidgetPredicate((widget) => widget is CustomPaint && widget.painter is IconParticlesPainter);

void main() {
  group('RawIcon animations', () {
    group('pop', () {
      const pop = IconAnimation.pop(_duration);

      testWidgets('stays still on its first build', (tester) async {
        // Act
        await _pump(tester: tester, animation: pop, animateOn: 0);

        // Assert
        expect(_transforms, findsOneWidget);
        expect(tester.hasRunningAnimations, isFalse);
      });

      testWidgets('grows to 125 %, dips to 95 % and settles when the value changes', (tester) async {
        // Arrange
        await _pump(tester: tester, animation: pop, animateOn: 0);

        // Act
        await _pump(tester: tester, animation: pop, animateOn: 1);
        await tester.pump(_duration * 0.35);
        final peak = _motionScaleOf(tester);
        await tester.pump(_duration * 0.3);
        final dip = _motionScaleOf(tester);
        await tester.pumpAndSettle();

        // Assert
        expect(peak, closeTo(1.25, 0.01));
        expect(dip, closeTo(0.95, 0.01));
        expect(_transforms, findsOneWidget);
        expect(_motionScaleOf(tester), 1);
      });

      testWidgets('does not play when the value stays the same', (tester) async {
        // Arrange
        await _pump(tester: tester, animation: pop, animateOn: 0);

        // Act
        await _pump(tester: tester, animation: pop, animateOn: 0, icon: _heartFill);

        // Assert
        expect(tester.hasRunningAnimations, isFalse);
        expect(_glyphOf(tester), Icons.favorite);
      });

      testWidgets('plays again from its start when the value changes while it plays', (tester) async {
        // Arrange
        await _pump(tester: tester, animation: pop, animateOn: 0);
        await _pump(tester: tester, animation: pop, animateOn: 1);
        await tester.pump(_duration * 0.8);

        // Act
        await _pump(tester: tester, animation: pop, animateOn: 2);
        await tester.pump(_duration * 0.35);

        // Assert
        expect(_motionScaleOf(tester), closeTo(1.25, 0.01));
      });
    });

    group('pulse', () {
      testWidgets('swells to 115 % and fades to 60 % once, then rests', (tester) async {
        // Arrange
        const pulse = IconAnimation.pulse(duration: _duration);
        await _pump(tester: tester, animation: pulse, animateOn: false);

        // Act
        await _pump(tester: tester, animation: pulse, animateOn: true);
        await tester.pump(_duration * 0.5);
        final scale = _motionScaleOf(tester);
        final opacity = tester.widget<Opacity>(find.byType(Opacity)).opacity;
        await tester.pumpAndSettle();

        // Assert
        expect(scale, closeTo(1.15, 0.001));
        expect(opacity, closeTo(0.6, 0.001));
        expect(find.byType(Opacity), findsNothing);
        expect(_transforms, findsOneWidget);
      });

      testWidgets('repeats from its first build for as long as the icon is given it', (tester) async {
        // Arrange
        const pulse = IconAnimation.pulse(duration: _duration, isRepeating: true);

        // Act
        await _pump(tester: tester, animation: pulse);
        await tester.pump(_duration * 2.5);

        // Assert
        expect(tester.hasRunningAnimations, isTrue);
        expect(_motionScaleOf(tester), closeTo(1.15, 0.001));
      });

      testWidgets('stops at rest once the icon is given no repeating pulse', (tester) async {
        // Arrange
        await _pump(
          tester: tester,
          animation: const IconAnimation.pulse(duration: _duration, isRepeating: true),
        );
        await tester.pump(_duration * 0.5);

        // Act
        await _pump(tester: tester, animation: null);

        // Assert
        expect(tester.hasRunningAnimations, isFalse);
        expect(find.byType(Opacity), findsNothing);
        expect(_transforms, findsOneWidget);
      });

      testWidgets('stops at rest once the icon is given a pulse that plays once', (tester) async {
        // Arrange
        await _pump(
          tester: tester,
          animation: const IconAnimation.pulse(duration: _duration, isRepeating: true),
        );
        await tester.pump(_duration * 0.5);

        // Act
        await _pump(
          tester: tester,
          animation: const IconAnimation.pulse(duration: _duration),
        );

        // Assert
        expect(tester.hasRunningAnimations, isFalse);
        expect(find.byType(Opacity), findsNothing);
        expect(_transforms, findsOneWidget);
      });
    });

    group('flip', () {
      const flip = IconAnimation.flip(_duration);

      testWidgets('turns the icon before away, then the new icon in', (tester) async {
        // Arrange
        await _pump(tester: tester, animation: flip, animateOn: false);

        // Act
        await _pump(tester: tester, animation: flip, animateOn: true, icon: _heartFill);
        await tester.pump(_duration * 0.25);
        final leaving = _glyphOf(tester);
        await tester.pump(_duration * 0.5);
        final coming = _glyphOf(tester);
        await tester.pumpAndSettle();

        // Assert
        expect(leaving, Icons.favorite_border);
        expect(coming, Icons.favorite);
        expect(_glyphOf(tester), Icons.favorite);
        expect(_transforms, findsOneWidget);
      });

      testWidgets('turns the icon around its vertical axis', (tester) async {
        // Arrange
        await _pump(tester: tester, animation: flip, animateOn: false);

        // Act
        await _pump(tester: tester, animation: flip, animateOn: true, icon: _heartFill);
        await tester.pump(_duration * 0.25);

        // Assert
        final width = tester.getRect(find.byType(Icon)).width;
        expect(width, lessThan(24));
      });
    });

    group('particles', () {
      testWidgets('bursts in the color of the icon behind it', (tester) async {
        // Arrange
        const particles = IconAnimation.particles(duration: _duration);
        await _pump(tester: tester, animation: particles, animateOn: false);

        // Act
        await _pump(tester: tester, animation: particles, animateOn: true);
        await tester.pump(_duration * 0.4);

        // Assert
        final painter = tester.widget<CustomPaint>(_burst).painter! as IconParticlesPainter;
        expect(painter.color, _red);
        expect(painter.progress, closeTo(0.4, 0.001));
        expect(tester.renderObject(_burst), paints..circle());
        expect(tester.getSize(find.byType(RawIcon)), const Size(24, 24));
      });

      testWidgets('takes the burst away once it ends', (tester) async {
        // Arrange
        const particles = IconAnimation.particles(duration: _duration);
        await _pump(tester: tester, animation: particles, animateOn: false);
        await _pump(tester: tester, animation: particles, animateOn: true);
        await tester.pump(_duration * 0.5);

        // Act
        await tester.pumpAndSettle();

        // Assert
        expect(_burst, findsNothing);
        expect(tester.hasRunningAnimations, isFalse);
      });

      testWidgets('bursts in the color it is given', (tester) async {
        // Arrange
        const particles = IconAnimation.particles(duration: _duration, color: Color(0xFF00FF00));
        await _pump(tester: tester, animation: particles, animateOn: 0);

        // Act
        await _pump(tester: tester, animation: particles, animateOn: 1);
        await tester.pump(_duration * 0.5);

        // Assert
        final painter = tester.widget<CustomPaint>(_burst).painter! as IconParticlesPainter;
        expect(painter.color, const Color(0xFF00FF00));
      });

      test('paints nothing before and after the burst', () {
        // Arrange
        const before = IconParticlesPainter(progress: 0, color: _red);
        const after = IconParticlesPainter(progress: 1, color: _red);

        // Act
        final isRepainted = after.shouldRepaint(before);

        // Assert
        expect(isRepainted, isTrue);
        expect((Canvas canvas) => before.paint(canvas, const Size(24, 24)), paintsNothing);
        expect((Canvas canvas) => after.paint(canvas, const Size(24, 24)), paintsNothing);
      });
    });

    group('when the system asks for less motion', () {
      testWidgets('shows the final state of a pop at once', (tester) async {
        // Arrange
        const pop = IconAnimation.pop(_duration);
        await _pump(tester: tester, animation: pop, animateOn: 0, isMotionReduced: true);

        // Act
        await _pump(tester: tester, animation: pop, animateOn: 1, isMotionReduced: true);

        // Assert
        expect(tester.hasRunningAnimations, isFalse);
        expect(_transforms, findsOneWidget);
      });

      testWidgets('shows the new icon of a flip at once', (tester) async {
        // Arrange
        const flip = IconAnimation.flip(_duration);
        await _pump(tester: tester, animation: flip, animateOn: false, isMotionReduced: true);

        // Act
        await _pump(tester: tester, animation: flip, animateOn: true, icon: _heartFill, isMotionReduced: true);

        // Assert
        expect(tester.hasRunningAnimations, isFalse);
        expect(_glyphOf(tester), Icons.favorite);
      });

      testWidgets('bursts no particles', (tester) async {
        // Arrange
        const particles = IconAnimation.particles(duration: _duration);
        await _pump(tester: tester, animation: particles, animateOn: false, isMotionReduced: true);

        // Act
        await _pump(tester: tester, animation: particles, animateOn: true, isMotionReduced: true);

        // Assert
        expect(_burst, findsNothing);
      });

      testWidgets('plays no repeating pulse', (tester) async {
        // Act
        await _pump(
          tester: tester,
          animation: const IconAnimation.pulse(duration: _duration, isRepeating: true),
          isMotionReduced: true,
        );

        // Assert
        expect(tester.hasRunningAnimations, isFalse);
        expect(find.byType(Opacity), findsNothing);
      });

      testWidgets('stops a play at rest once the system asks for it', (tester) async {
        // Arrange
        const pulse = IconAnimation.pulse(duration: _duration, isRepeating: true);
        await _pump(tester: tester, animation: pulse);
        await tester.pump(_duration * 0.5);

        // Act
        await _pump(tester: tester, animation: pulse, isMotionReduced: true);

        // Assert
        expect(tester.hasRunningAnimations, isFalse);
        expect(_transforms, findsOneWidget);
      });
    });

    testWidgets('lets its animation go when it leaves the screen while it plays', (tester) async {
      // Arrange
      const pop = IconAnimation.pop(_duration);
      await _pump(tester: tester, animation: pop, animateOn: 0);
      await _pump(tester: tester, animation: pop, animateOn: 1);
      await tester.pump(_duration * 0.5);

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(tester.takeException(), isNull);
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('lets a repeating pulse go when it leaves the screen', (tester) async {
      // Arrange
      await _pump(
        tester: tester,
        animation: const IconAnimation.pulse(duration: _duration, isRepeating: true),
      );
      await tester.pump(_duration * 0.5);

      // Act
      await tester.pumpWidget(const SizedBox());

      // Assert
      expect(tester.takeException(), isNull);
      expect(tester.hasRunningAnimations, isFalse);
    });

    test('compares two animations by their values', () {
      // Arrange
      const first = IconAnimation.pulse(duration: _duration, isRepeating: true);
      const second = IconAnimation.pulse(duration: Duration(milliseconds: 300), isRepeating: true);

      // Act
      final isEqual = first == second;

      // Assert
      expect(isEqual, isTrue);
      expect(first, isNot(const IconAnimation.pulse(duration: _duration)));
      expect(const IconAnimation.flip(_duration).motion, IconMotion.flip);
    });
  });
}
