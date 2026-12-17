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
import 'package:fiber_app/src/widgets/surface/render/surface_render.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/shown_family.dart';
import '../../../support/surface_harness.dart';

const Color _red = Color(0xFFFF0000);
const Color _blue = Color(0xFF0000FF);
const Color _green = Color(0xFF00FF00);

const FiberSurfaceStyle _states = FiberSurfaceStyle(
  background: FiberBackgroundFacet(
    fill: FiberStates<FiberFill>(
      normal: FiberFill.color(_red),
      pressed: FiberFill.color(_blue),
      hovered: FiberFill.color(_green),
      disabled: FiberFill.none(),
      selected: FiberStateValues<FiberFill>(normal: FiberFill.color(_blue)),
    ),
  ),
);

void main() {
  group('look', () {
    testWidgets('paints the background, the border and the outer shadow of the style', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        shape: FiberShapeFacet(
          shape: FiberStates<FiberShape>.all(FiberRoundedShape(radius: BorderRadius.all(Radius.circular(8)))),
        ),
        background: FiberBackgroundFacet(fill: FiberStates<FiberFill>.all(FiberFill.color(_red))),
        border: FiberBorderFacet(
          sides: FiberStates<FiberBorderSides>.all(
            FiberBorderSides.all(FiberBorderSide(fill: FiberFill.color(_blue), width: 2)),
          ),
        ),
        shadow: FiberShadowFacet(
          layers: FiberStates<FiberShadowLayers>.all(
            FiberShadowLayers(
              layers: <FiberShadowLayer>[FiberShadowLayer(color: _green, blurRadius: 4, offset: Offset(0, 2))],
            ),
          ),
        ),
      );

      // Act
      await pumpSurface(tester, const FiberSurface(style: style, child: content));

      // Assert
      expect(
        tester.renderObject(find.byType(CustomPaint).first),
        paints
          ..path(color: _green)
          ..path(color: _red)
          ..path(color: _blue, style: PaintingStyle.stroke, strokeWidth: 4),
      );
    });

    testWidgets('takes the values of the states it is in, the selected layer over the others', (tester) async {
      // Arrange
      await pumpSurface(tester, FiberSurface(style: _states, onTap: () {}, child: content));

      // Act
      final rest = paintOf(tester).look.fill;
      final gesture = await tester.startGesture(tester.getCenter(find.byKey(contentKey)));
      await tester.pump(kPressTimeout);
      final pressed = paintOf(tester).look.fill;
      await gesture.up();
      await pumpSurface(tester, FiberSurface(style: _states, isSelected: true, onTap: () {}, child: content));
      final selected = paintOf(tester).look.fill;
      await pumpSurface(tester, FiberSurface(style: _states, isEnabled: false, onTap: () {}, child: content));
      final disabled = paintOf(tester).look.fill;

      // Assert
      expect(rest, const FiberFill.color(_red));
      expect(pressed, const FiberFill.color(_blue));
      expect(selected, const FiberFill.color(_blue));
      expect(disabled, const FiberFill.none());
    });

    testWidgets('moves to the look of a new state along the motion of its effects', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        background: FiberBackgroundFacet(
          fill: FiberStates<FiberFill>(
            normal: FiberFill.color(Color(0xFF000000)),
            selected: FiberStateValues<FiberFill>(normal: FiberFill.color(Color(0xFFFFFFFF))),
          ),
        ),
        motion: FiberMotionFacet(
          effects: FiberMotionSpec.timing(duration: Duration(milliseconds: 200), curve: FiberCurve.linear),
        ),
      );
      await pumpSurface(tester, const FiberSurface(style: style, child: content));

      // Act
      await pumpSurface(tester, const FiberSurface(style: style, isSelected: true, child: content));
      await tester.pump(const Duration(milliseconds: 100));
      final halfway = paintOf(tester).look.fill;
      await tester.pumpAndSettle();
      final end = paintOf(tester).look.fill;

      // Assert
      expect((halfway! as FiberColorFill).color.r, closeTo(0.5, 0.02));
      expect(end, const FiberFill.color(Color(0xFFFFFFFF)));
    });

    testWidgets('jumps to the new look when the system asks for less motion, or fades when the style says so', (
      tester,
    ) async {
      // Arrange
      FiberSurfaceStyle style(FiberReducedMotion reduced) => FiberSurfaceStyle(
        shape: const FiberShapeFacet(
          shape: FiberStates<FiberShape>(
            normal: FiberRectangleShape(),
            selected: FiberStateValues<FiberShape>(normal: FiberPillShape()),
          ),
        ),
        background: const FiberBackgroundFacet(
          fill: FiberStates<FiberFill>(
            normal: FiberFill.color(Color(0xFF000000)),
            selected: FiberStateValues<FiberFill>(normal: FiberFill.color(Color(0xFFFFFFFF))),
          ),
        ),
        motion: FiberMotionFacet(
          spatial: const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
          effects: const FiberMotionSpec.timing(duration: Duration(milliseconds: 200), curve: FiberCurve.easeIn),
          reducedMotion: reduced,
        ),
      );
      const media = MediaQueryData(size: Size(400, 600), disableAnimations: true);
      await pumpSurface(
        tester,
        FiberSurface(style: style(FiberReducedMotion.jump), child: content),
        media: media,
      );

      // Act
      await pumpSurface(
        tester,
        FiberSurface(style: style(FiberReducedMotion.jump), isSelected: true, child: content),
        media: media,
      );
      final jumped = paintOf(tester).look;
      await pumpSurface(
        tester,
        FiberSurface(style: style(FiberReducedMotion.fade), child: content),
        media: media,
      );
      await tester.pumpAndSettle();
      await pumpSurface(
        tester,
        FiberSurface(style: style(FiberReducedMotion.fade), isSelected: true, child: content),
        media: media,
      );
      await tester.pump(const Duration(milliseconds: 100));
      final faded = paintOf(tester).look;

      // Assert
      expect(jumped.fill, const FiberFill.color(Color(0xFFFFFFFF)));
      expect(jumped.shape, const FiberPillShape());
      expect((faded.fill! as FiberColorFill).color.r, closeTo(0.5, 0.02));
      expect(faded.shape, const FiberPillShape());
    });

    testWidgets('springs and springs of the theme move the look to its end', (tester) async {
      // Arrange
      FiberSurfaceStyle style(FiberMotionSpec spec) => FiberSurfaceStyle(
        effects: const FiberEffectsFacet(
          opacity: FiberStates<double>(normal: 1, selected: FiberStateValues<double>(normal: 0.5)),
        ),
        motion: FiberMotionFacet(spatial: spec, effects: spec),
      );
      final specs = <FiberMotionSpec>[
        const FiberMotionSpec.spring(duration: Duration(milliseconds: 300), bounce: 0.2),
        const FiberMotionSpec.spring(duration: Duration(milliseconds: 300), delay: Duration(milliseconds: 50)),
        const FiberMotionSpec.themed(FiberSpringToken.fastEffects),
        const FiberMotionSpec.timing(duration: Duration(milliseconds: 100), delay: Duration(milliseconds: 50)),
        const FiberMotionSpec.keyframes(
          keyframes: <FiberKeyframe>[FiberKeyframe(value: 0.5), FiberKeyframe(value: 1)],
          duration: Duration(milliseconds: 100),
        ),
        const FiberMotionSpec.repeat(spec: FiberMotionSpec.timing(duration: Duration(milliseconds: 100))),
      ];

      for (final spec in specs) {
        // Act
        await pumpSurface(tester, FiberSurface(style: style(spec), child: content));
        await pumpSurface(tester, FiberSurface(style: style(spec), isSelected: true, child: content));
        await tester.pump(const Duration(milliseconds: 1));
        await tester.pumpAndSettle();

        // Assert
        expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.5);
        await pumpSurface(tester, const SizedBox());
      }
    });
  });

  group('pointer and keyboard', () {
    for (final family in pointerFamilies) {
      testWidgets('shows the hover, a hand and the hovered values in a ${family.name} app', (tester) async {
        // Arrange
        showFamily(family);
        final hovers = <bool>[];
        await pumpSurface(
          tester,
          FiberSurface(style: _states, onTap: () {}, onHoverChanged: hovers.add, child: content),
        );

        // Act
        final cursor = await cursorOver(tester);

        // Assert
        expect(cursor, SystemMouseCursors.click);
        expect(paintOf(tester).look.fill, const FiberFill.color(_green));
        expect(hovers, <bool>[true]);
      });
    }

    testWidgets('shows the wait cursor while it loads and the arrow once disabled, on a computer', (tester) async {
      // Arrange
      showFamily(FiberPlatformFamily.desktop);
      await pumpSurface(
        tester,
        FiberSurface(style: const FiberSurfaceStyle(), isLoading: true, onTap: () {}, child: content),
      );

      // Act
      final loading = await cursorOver(tester);
      await pumpSurface(
        tester,
        FiberSurface(style: const FiberSurfaceStyle(), isEnabled: false, onTap: () {}, child: content),
      );
      await tester.pump();
      final disabled = RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1);

      // Assert
      expect(loading, SystemMouseCursors.wait);
      expect(disabled, SystemMouseCursors.basic);
    });

    testWidgets('adds no mouse region on a phone', (tester) async {
      // Arrange
      showFamily(FiberPlatformFamily.mobile);

      // Act
      await pumpSurface(
        tester,
        FiberSurface(style: const FiberSurfaceStyle(), onTap: () {}, tooltip: 'Save', child: content),
      );

      // Assert
      expect(find.descendant(of: find.byType(FiberSurface), matching: find.byType(MouseRegion)), findsNothing);
      expect(find.byType(RawTooltip), findsNothing);
    });

    testWidgets('shows its focus ring once the keyboard reaches it, and runs onTap with Enter', (tester) async {
      // Arrange
      showFamily(FiberPlatformFamily.desktop);
      var taps = 0;
      final focus = <bool>[];
      const style = FiberSurfaceStyle(
        focusRing: FiberFocusRingFacet(color: _blue, width: 2, offset: 2, innerColor: _green, blurRadius: 2),
      );
      await pumpSurface(
        tester,
        FiberSurface(style: style, onTap: () => taps++, onFocusChanged: focus.add, child: content),
      );

      // Act
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      final ring = paintOf(tester).look.focusRing;
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();

      // Assert
      expect(ring, 1);
      expect(taps, 1);
      expect(focus, <bool>[true]);
      expect(
        tester.renderObject(find.byType(CustomPaint).first),
        paints
          ..path(color: _green)
          ..path(color: _blue, style: PaintingStyle.stroke),
      );
    });

    testWidgets('a ring that follows the focus inside shows when a child gains it', (tester) async {
      // Arrange
      final inside = FocusNode();
      addTearDown(inside.dispose);
      const style = FiberSurfaceStyle(
        focusRing: FiberFocusRingFacet(
          color: _blue,
          trigger: FiberFocusRingTrigger.within,
          isShownForPointerFocus: true,
        ),
      );
      await pumpSurface(
        tester,
        FiberSurface(
          style: style,
          child: Focus(focusNode: inside, child: content),
        ),
      );

      // Act
      inside.requestFocus();
      await tester.pump();

      // Assert
      expect(paintOf(tester).look.focusRing, 1);
    });

    testWidgets('its shortcuts and its access key run onTap from anywhere on a computer', (tester) async {
      // Arrange
      showFamily(FiberPlatformFamily.desktop);
      var taps = 0;
      const style = FiberSurfaceStyle(
        keyboard: FiberKeyboardFacet(
          shortcuts: <ShortcutActivator>[SingleActivator(LogicalKeyboardKey.keyS, control: true)],
          accessKey: 'p',
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () => taps++, child: content));

      // Act
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyP, character: 'p');
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyQ);
      await pumpSurface(tester, FiberSurface(style: const FiberSurfaceStyle(), onTap: () => taps++, child: content));
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);

      // Assert
      expect(taps, 2);
    });

    testWidgets('only the activation keys of its style run onTap, and it takes the focus first when it asks', (
      tester,
    ) async {
      // Arrange
      showFamily(FiberPlatformFamily.web);
      var taps = 0;
      const style = FiberSurfaceStyle(
        keyboard: FiberKeyboardFacet(
          activationKeys: <FiberActivationKey>[FiberActivationKey.space],
          isAutofocused: true,
          focusOrder: 1,
          focusScrollPadding: EdgeInsets.all(8),
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () => taps++, child: content));
      await tester.pump();

      // Act
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();

      // Assert
      expect(taps, 1);
      expect(find.byType(FocusTraversalOrder), findsOneWidget);
    });

    testWidgets('shows its tooltip while the mouse rests on it, in the style of its pointer', (tester) async {
      // Arrange
      showFamily(FiberPlatformFamily.desktop);
      const style = FiberSurfaceStyle(
        pointer: FiberPointerFacet(
          tooltip: FiberTooltipStyle(
            waitDuration: Duration(milliseconds: 10),
            background: FiberFill.color(_red),
            padding: EdgeInsets.all(4),
            margin: EdgeInsets.all(2),
            maxWidth: 200,
            maxLines: 1,
            trigger: FiberTooltipTrigger.tap,
            border: FiberBorderSide(fill: FiberFill.color(_blue), width: 1),
          ),
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () {}, tooltip: 'Save', child: content));

      // Act
      await cursorOver(tester);
      await tester.pump(const Duration(milliseconds: 20));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Save'), findsOneWidget);
    });

    testWidgets('a glow follows the mouse over it on a computer', (tester) async {
      // Arrange
      showFamily(FiberPlatformFamily.desktop);
      const style = FiberSurfaceStyle(
        feedback: FiberFeedbackFacet(
          effects: <FiberFeedbackEffect>[FiberPointerGlowFeedback(color: _blue, radius: 30)],
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () {}, child: content));

      // Act
      await cursorOver(tester);
      final spots = paintOf(tester).spots;

      // Assert
      expect(spots.single.center, const Offset(50, 20));
      expect(spots.single.isSoft, isTrue);
      expect(tester.renderObject(find.byType(CustomPaint).first), paints..circle(x: 50, y: 20, radius: 30));
    });
  });

  group('feedback', () {
    testWidgets('a press grows a ripple from where it went down, which fades once released', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        feedback: FiberFeedbackFacet(
          effects: <FiberFeedbackEffect>[
            FiberRippleFeedback(color: _blue),
            FiberRippleFeedback(color: _green, isCentered: true, isBounded: false, radius: 10),
          ],
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () {}, child: content));
      final corner = tester.getTopLeft(find.byKey(contentKey));

      // Act
      final gesture = await tester.startGesture(corner + const Offset(10, 10));
      await tester.pump(kPressTimeout);
      await tester.pump(const Duration(milliseconds: 300));
      final grown = paintOf(tester).spots;
      await gesture.up();
      await tester.pumpAndSettle();
      final faded = paintOf(tester).spots;

      // Assert
      expect(grown.first.center, const Offset(10, 10));
      expect(grown.first.radius, closeTo(const Offset(90, 30).distance, 0.01));
      expect(grown.last.center, const Offset(50, 20));
      expect(grown.last.isClipped, isFalse);
      expect(faded, isEmpty);
    });

    testWidgets('a highlight stays for its least time even after a short tap', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        feedback: FiberFeedbackFacet(
          effects: <FiberFeedbackEffect>[
            FiberHighlightFeedback(
              color: _blue,
              motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 50)),
              minDuration: Duration(milliseconds: 300),
            ),
          ],
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () {}, child: content));

      // Act
      final gesture = await tester.startGesture(tester.getCenter(find.byKey(contentKey)));
      await tester.pump(kPressTimeout);
      await tester.pump(const Duration(milliseconds: 60));
      await gesture.up();
      await tester.pump(const Duration(milliseconds: 100));
      final held = paintOf(tester).highlight;
      await tester.pumpAndSettle();
      final gone = paintOf(tester).highlight;

      // Assert
      expect(held, _blue);
      expect(gone, isNull);
    });

    testWidgets('a press fades, squishes and tilts the surface, which comes back once released', (tester) async {
      // Arrange
      const motion = FiberMotionSpec.timing(duration: Duration(milliseconds: 100));
      const style = FiberSurfaceStyle(
        feedback: FiberFeedbackFacet(
          effects: <FiberFeedbackEffect>[
            FiberOpacityFeedback(opacity: 0.5, motion: motion),
            FiberSquishFeedback(amount: 0.1, motion: motion),
            FiberTiltFeedback(maxAngleTurns: 0.02, motion: motion),
          ],
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () {}, child: content));

      // Act
      final gesture = await tester.startGesture(tester.getTopLeft(find.byKey(contentKey)) + const Offset(1, 1));
      await tester.pump(kPressTimeout);
      await tester.pumpAndSettle();
      final pressed = tester.widget<Opacity>(find.byType(Opacity)).opacity;
      final transform = tester.widget<SurfaceTransform>(find.byType(SurfaceTransform)).extra;
      await gesture.up();
      await tester.pumpAndSettle();

      // Assert
      expect(pressed, 0.5);
      expect(transform, isNotNull);
      expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 1);
      expect(tester.widget<SurfaceTransform>(find.byType(SurfaceTransform)).extra, isNull);
    });

    testWidgets('a short tap bounces in full, and the keyboard bounces it too', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        feedback: FiberFeedbackFacet(
          effects: <FiberFeedbackEffect>[
            FiberScaleFeedback(
              scale: 0.8,
              motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100), curve: FiberCurve.linear),
            ),
          ],
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () {}, child: content));
      double scale() => tester.widget<ScaleTransition>(find.byType(ScaleTransition)).scale.value;

      // Act
      await tester.tap(find.byKey(contentKey));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final bottom = scale();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final keyed = scale();
      await tester.pumpAndSettle();

      // Assert
      expect(bottom, closeTo(0.8, 0.01));
      expect(keyed, closeTo(0.8, 0.01));
      expect(scale(), 1);
    });

    testWidgets('when the system asks for less motion, nothing bounces and a ripple is a plain color', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        feedback: FiberFeedbackFacet(
          effects: <FiberFeedbackEffect>[
            FiberScaleFeedback(scale: 0.8, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100))),
            FiberRippleFeedback(color: _blue, highlightColor: _green),
            FiberOpacityFeedback(opacity: 0.5),
            FiberSquishFeedback(amount: 0.1),
          ],
        ),
      );
      var taps = 0;
      await pumpSurface(
        tester,
        FiberSurface(style: style, onTap: () => taps++, child: content),
        media: const MediaQueryData(size: Size(400, 600), disableAnimations: true),
      );

      // Act
      final gesture = await tester.startGesture(tester.getCenter(find.byKey(contentKey)));
      await tester.pump(kPressTimeout);
      final held = paintOf(tester);
      final scale = tester.widget<ScaleTransition>(find.byType(ScaleTransition)).scale.value;
      await gesture.up();
      await tester.pumpAndSettle();

      // Assert
      expect(held.highlight, _green);
      expect(held.spots, isEmpty);
      expect(scale, 1);
      expect(taps, 1);
      expect(paintOf(tester).highlight, isNull);
    });

    testWidgets('a sparkle shows as a ripple of its color until Fiber draws it', (tester) async {
      // Arrange
      const style = FiberSurfaceStyle(
        feedback: FiberFeedbackFacet(effects: <FiberFeedbackEffect>[FiberSparkleFeedback(color: _blue)]),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () {}, child: content));

      // Act
      final gesture = await tester.startGesture(tester.getCenter(find.byKey(contentKey)));
      await tester.pump(kPressTimeout);
      await tester.pump(const Duration(milliseconds: 100));
      final spots = paintOf(tester).spots;
      await gesture.up();
      await tester.pumpAndSettle();

      // Assert
      expect(spots.single.color.b, 1);
    });
  });

  group('haptics', () {
    const haptics = FiberSurfaceStyle(
      haptics: FiberHapticsFacet(
        rules: <FiberHapticRule>[
          FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light),
          FiberHapticRule(trigger: FiberHapticTrigger.longPress, kind: FiberHapticKind.heavy),
        ],
        minInterval: Duration(seconds: 1),
        sound: FiberSoundRef.system(FiberSystemSound.click),
      ),
    );

    testWidgets('plays its rules on a phone, once within their least interval, with the sound of the system', (
      tester,
    ) async {
      // Arrange
      showFamily(FiberPlatformFamily.mobile);
      final calls = recordPlatformCalls(tester);
      await pumpSurface(tester, FiberSurface(style: haptics, onTap: () {}, onLongPress: () {}, child: content));

      // Act
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(seconds: 2));
      await tester.longPress(find.byKey(contentKey));
      await tester.pumpAndSettle();

      // Assert
      expect(calls, <String>[
        'HapticFeedback.vibrate HapticFeedbackType.lightImpact',
        'SystemSound.play SystemSoundType.click',
        'HapticFeedback.vibrate HapticFeedbackType.heavyImpact',
        'SystemSound.play SystemSoundType.click',
      ]);
    });

    testWidgets('plays nothing on a computer', (tester) async {
      // Arrange
      showFamily(FiberPlatformFamily.desktop);
      final calls = recordPlatformCalls(tester);
      await pumpSurface(tester, FiberSurface(style: haptics, onTap: () {}, child: content));

      // Act
      await tester.tap(find.byKey(contentKey));
      await tester.pump();

      // Assert
      expect(calls, isEmpty);
    });

    testWidgets('a pattern plays each beat at its time in place of the kind', (tester) async {
      // Arrange
      showFamily(FiberPlatformFamily.mobile);
      final calls = recordPlatformCalls(tester);
      const style = FiberSurfaceStyle(
        haptics: FiberHapticsFacet(
          rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
          pattern: FiberHapticPattern(
            events: <FiberHapticEvent>[
              FiberHapticEvent(time: Duration.zero, kind: FiberHapticKind.medium),
              FiberHapticEvent(time: Duration(milliseconds: 100), kind: FiberHapticKind.selection),
            ],
          ),
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () {}, child: content));

      // Act
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 150));

      // Assert
      expect(calls, <String>[
        'HapticFeedback.vibrate HapticFeedbackType.mediumImpact',
        'HapticFeedback.vibrate HapticFeedbackType.selectionClick',
      ]);
    });
  });

  group('activation', () {
    testWidgets('a long press waits the time of its activation', (tester) async {
      // Arrange
      var presses = 0;
      const style = FiberSurfaceStyle(activation: FiberActivationFacet(longPressDuration: Duration(seconds: 2)));
      await pumpSurface(tester, FiberSurface(style: style, onLongPress: () => presses++, child: content));

      // Act
      final gesture = await tester.startGesture(tester.getCenter(find.byKey(contentKey)));
      await tester.pump(const Duration(seconds: 1));
      final early = presses;
      await tester.pump(const Duration(seconds: 2));
      await gesture.up();

      // Assert
      expect(early, 0);
      expect(presses, 1);
    });

    testWidgets('tells a double tap within its own timeout, a lone tap running once it has passed', (tester) async {
      // Arrange
      final calls = <String>[];
      const style = FiberSurfaceStyle(activation: FiberActivationFacet(doubleTapTimeout: Duration(milliseconds: 200)));
      await pumpSurface(
        tester,
        FiberSurface(
          style: style,
          onTap: () => calls.add('tap'),
          onDoubleTap: () => calls.add('double'),
          child: content,
        ),
      );

      // Act
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 300));

      // Assert
      expect(calls, <String>['double', 'tap']);
    });

    testWidgets('a tap that does not wait for a second one runs at once', (tester) async {
      // Arrange
      final calls = <String>[];
      const style = FiberSurfaceStyle(activation: FiberActivationFacet(isDoubleTapWaited: false));
      await pumpSurface(
        tester,
        FiberSurface(
          style: style,
          onTap: () => calls.add('tap'),
          onDoubleTap: () => calls.add('double'),
          child: content,
        ),
      );

      // Act
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 500));

      // Assert
      expect(calls, <String>['tap', 'double']);
    });

    testWidgets('runs as the finger goes down when its phase says so, at most once per least interval', (tester) async {
      // Arrange
      final calls = <String>[];
      const style = FiberSurfaceStyle(
        activation: FiberActivationFacet(
          triggerPhase: FiberTriggerPhase.down,
          minTapInterval: Duration(seconds: 1),
          pressDelay: Duration(milliseconds: 50),
        ),
      );
      final pressed = <bool>[];
      await pumpSurface(
        tester,
        FiberSurface(style: style, onTap: () => calls.add('tap'), onPressedChanged: pressed.add, child: content),
      );

      // Act
      final gesture = await tester.startGesture(tester.getCenter(find.byKey(contentKey)));
      await tester.pump(kPressTimeout);
      final early = List<String>.of(calls);
      await tester.pump(const Duration(milliseconds: 60));
      await gesture.up();
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 100));

      // Assert
      expect(early, <String>['tap']);
      expect(calls, <String>['tap']);
      expect(pressed, <bool>[true, false]);
    });

    testWidgets('runs again and again while it is held', (tester) async {
      // Arrange
      var taps = 0;
      const style = FiberSurfaceStyle(
        activation: FiberActivationFacet(
          repeatWhileHeld: FiberRepeatWhileHeld(
            delay: Duration(milliseconds: 300),
            interval: Duration(milliseconds: 100),
          ),
        ),
      );
      await pumpSurface(tester, FiberSurface(style: style, onTap: () => taps++, child: content));

      // Act
      final gesture = await tester.startGesture(tester.getCenter(find.byKey(contentKey)));
      await tester.pump(kPressTimeout);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));
      await gesture.up();
      final held = taps;
      await tester.pump(const Duration(milliseconds: 500));

      // Assert
      expect(held, greaterThanOrEqualTo(3));
      expect(taps, held);
    });

    testWidgets('lets touches through or stops them as its pass-through says', (tester) async {
      // Arrange
      var taps = 0;
      Widget surface(FiberPointerPassThrough passThrough) => FiberSurface(
        style: FiberSurfaceStyle(activation: FiberActivationFacet(pointerPassThrough: passThrough)),
        onTap: () => taps++,
        child: content,
      );

      // Act
      await pumpSurface(tester, surface(FiberPointerPassThrough.ignore));
      await tester.tap(find.byKey(contentKey), warnIfMissed: false);
      await pumpSurface(tester, surface(FiberPointerPassThrough.absorb));
      await tester.tap(find.byKey(contentKey), warnIfMissed: false);
      await pumpSurface(tester, surface(FiberPointerPassThrough.none));
      await tester.tap(find.byKey(contentKey));
      await tester.pump(const Duration(milliseconds: 500));

      // Assert
      expect(taps, 1);
    });

    testWidgets('answers a touch around it within its hit insets, and only inside its hit shape', (tester) async {
      // Arrange
      var taps = 0;
      const style = FiberSurfaceStyle(
        sizing: FiberSizingFacet(hitInsets: EdgeInsets.all(10), hitShape: FiberOvalShape()),
        activation: FiberActivationFacet(
          allowedPointerKinds: <FiberPointerKind>[FiberPointerKind.touch, FiberPointerKind.mouse],
          touchSlop: 30,
          hitTestBehavior: HitTestBehavior.opaque,
        ),
      );
      await pumpSurface(
        tester,
        Padding(
          padding: const EdgeInsets.all(40),
          child: FiberSurface(style: style, onTap: () => taps++, child: content),
        ),
      );
      final rect = tester.getRect(find.byKey(contentKey));

      // Act
      await tester.tapAt(rect.centerLeft - const Offset(5, 0));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tapAt(rect.topLeft + const Offset(1, 1));
      await tester.pump(const Duration(milliseconds: 500));

      // Assert
      expect(taps, 1);
    });
  });
}
