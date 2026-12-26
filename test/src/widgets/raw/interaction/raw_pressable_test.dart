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
import 'package:fiber_app/src/widgets/surface/painting/surface_front_painter.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_paint.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/shown_family.dart';

const Key _child = Key('child');
const Color _pressed = Color(0x29FA062B);
const Color _hovered = Color(0x14FA062B);
const Color _focused = Color(0x1FFA062B);
const Color _none = Color(0x00000000);

Future<void> _pump({required WidgetTester tester, required Widget pressable}) => tester.pumpWidget(
  MediaQuery(
    data: const MediaQueryData(size: Size(400, 600)),
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Shortcuts(
        shortcuts: WidgetsApp.defaultShortcuts,
        child: Actions(
          actions: WidgetsApp.defaultActions,
          child: FocusScope(autofocus: true, child: Center(child: pressable)),
        ),
      ),
    ),
  ),
);

RawPressable _pressable({
  MouseCursor disabledCursor = SystemMouseCursors.basic,
  VoidCallback? onTap,
  VoidCallback? onDoubleTap,
  VoidCallback? onLongPress,
  bool isEnabled = true,
  bool isHapticFeedbackOn = false,
  double? width,
  double? height,
  double minSize = 0,
  Color? color,
}) => RawPressable(
  onTap: onTap,
  onDoubleTap: onDoubleTap,
  onLongPress: onLongPress,
  isEnabled: isEnabled,
  isHapticFeedbackOn: isHapticFeedbackOn,
  pressedColor: _pressed,
  hoveredColor: _hovered,
  focusedColor: _focused,
  width: width,
  height: height,
  minSize: minSize,
  color: color,
  disabledOpacity: 0.38,
  disabledCursor: disabledCursor,
  child: const ColoredBox(key: _child, color: Color(0xFFFFFFFF), child: SizedBox(width: 100, height: 40)),
);

/// What the only pressable paints.
SurfacePaint _paintOf(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.descendant(of: find.byType(RawPressable), matching: find.byType(CustomPaint)))
    .map((paint) => paint.foregroundPainter)
    .whereType<SurfaceFrontPainter>()
    .first
    .surface;

/// The color laid over the child of the only pressable.
Color? _overlayOf(WidgetTester tester) => _paintOf(tester).look.overlay ?? _none;

/// The cursor the mouse shows once it moved over the child.
Future<MouseCursor?> _cursorOver(WidgetTester tester) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  addTearDown(mouse.removePointer);
  await mouse.addPointer(location: Offset.zero);
  await mouse.moveTo(tester.getCenter(find.byKey(_child)));
  await tester.pump();
  return RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1);
}

/// Records the vibrations the app asks the system for.
List<String> _recordVibrations(WidgetTester tester) {
  final vibrations = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'HapticFeedback.vibrate') vibrations.add('${call.arguments}');
    return null;
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
  return vibrations;
}

void main() {
  testWidgets('a tap, a long press and a double tap each run their action', (tester) async {
    // Arrange
    final calls = <String>[];
    await _pump(
      tester: tester,
      pressable: _pressable(
        onTap: () => calls.add('tap'),
        onLongPress: () => calls.add('long'),
        onDoubleTap: () => calls.add('double'),
      ),
    );

    // Act
    await tester.tap(find.byKey(_child));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.longPress(find.byKey(_child));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(_child));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.byKey(_child));
    await tester.pumpAndSettle();

    // Assert
    expect(calls, <String>['tap', 'long', 'double']);
  });

  testWidgets('lays the pressed color over the child while it is held, and nothing once released', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () {}),
    );
    final before = _overlayOf(tester);

    // Act
    final gesture = await tester.startGesture(tester.getCenter(find.byKey(_child)));
    await tester.pump(kPressTimeout);
    final held = _overlayOf(tester);
    await gesture.up();
    await tester.pump();

    // Assert
    expect(before, _none);
    expect(held, _pressed);
    expect(_overlayOf(tester), _none);
  });

  testWidgets('lays the hovered color while the mouse is over it, and shows a hand', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () {}),
    );
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);

    // Act
    await mouse.moveTo(tester.getCenter(find.byKey(_child)));
    await tester.pump();

    // Assert
    expect(_overlayOf(tester), _hovered);
    expect(RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1), SystemMouseCursors.click);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('lays the focused color once the keyboard reaches it, and runs onTap with Enter', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () => taps++),
    );

    // Act
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    final focused = _overlayOf(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();

    // Assert
    expect(focused, _focused);
    expect(taps, 1);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('a disabled surface shows the arrow on a computer, or the cursor it is given', (tester) async {
    // Arrange
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () {}, isEnabled: false),
    );
    final basic = await _cursorOver(tester);

    // Act
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () {}, isEnabled: false, disabledCursor: SystemMouseCursors.forbidden),
    );
    await tester.pump();

    // Assert
    expect(basic, SystemMouseCursors.basic);
    expect(RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1), SystemMouseCursors.forbidden);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('a surface without any action leaves the cursor of the widgets under it', (tester) async {
    // Arrange
    await _pump(tester: tester, pressable: _pressable());

    // Act
    final cursor = await _cursorOver(tester);

    // Assert
    expect(cursor, SystemMouseCursors.basic);
    expect(
      tester
          .widget<MouseRegion>(find.descendant(of: find.byType(RawPressable), matching: find.byType(MouseRegion)).first)
          .cursor,
      MouseCursor.defer,
    );
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('a phone handles no mouse and no cursor, enabled or not', (tester) async {
    // Act
    await _pump(
      tester: tester,
      pressable: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _pressable(onTap: () {}),
          _pressable(onTap: () {}, isEnabled: false),
        ],
      ),
    );

    // Assert
    expect(find.descendant(of: find.byType(RawPressable), matching: find.byType(MouseRegion)), findsNothing);
    expect(
      find.descendant(of: find.byType(RawPressable), matching: find.byType(FocusableActionDetector)),
      findsNothing,
    );
  }, variant: TargetPlatformVariant.mobile());

  testWidgets('a phone with a keyboard still shows the focus and runs onTap with Enter', (tester) async {
    // Arrange
    var taps = 0;
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () => taps++),
    );

    // Act
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    final focused = _overlayOf(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();

    // Assert
    expect(focused, _focused);
    expect(taps, 1);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('a disabled surface fades, ignores taps and is told to a screen reader', (tester) async {
    // Arrange
    final semantics = tester.ensureSemantics();
    var taps = 0;
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () => taps++, isEnabled: false),
    );

    // Act
    await tester.tap(find.byKey(_child), warnIfMissed: false);
    await tester.pump(kPressTimeout);

    // Assert
    expect(taps, 0);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.38);
    expect(_overlayOf(tester), _none);
    expect(tester.getSemantics(find.byType(RawPressable)), isSemantics(isButton: true, hasEnabledState: true));
    semantics.dispose();
  });

  testWidgets('an enabled surface is a button a screen reader can tap', (tester) async {
    // Arrange
    final semantics = tester.ensureSemantics();
    var taps = 0;
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () => taps++),
    );

    // Act
    tester.semantics.tap(find.semantics.byAction(SemanticsAction.tap));

    // Assert
    expect(taps, 1);
    expect(
      tester.getSemantics(find.byType(RawPressable)),
      isSemantics(isButton: true, hasEnabledState: true, isEnabled: true, hasTapAction: true, isFocusable: true),
    );
    semantics.dispose();
  });

  testWidgets('without any action it does not react and keeps its look', (tester) async {
    // Arrange
    await _pump(tester: tester, pressable: _pressable());

    // Act
    final gesture = await tester.startGesture(tester.getCenter(find.byKey(_child)));
    await tester.pump(kPressTimeout);
    await gesture.up();

    // Assert
    expect(_overlayOf(tester), _none);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 1);
    expect(tester.widget<GestureDetector>(find.byType(GestureDetector)).onTapDown, isNull);
  });

  testWidgets('a tap makes a phone vibrate', (tester) async {
    // Arrange
    final vibrations = _recordVibrations(tester);
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () {}, isHapticFeedbackOn: true),
    );

    // Act
    await tester.tap(find.byKey(_child));

    // Assert
    expect(vibrations, <String>['HapticFeedbackType.mediumImpact']);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a tap makes no computer vibrate', (tester) async {
    // Arrange
    final vibrations = _recordVibrations(tester);
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () {}, isHapticFeedbackOn: true),
    );

    // Act
    await tester.tap(find.byKey(_child));

    // Assert
    expect(vibrations, isEmpty);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('a surface that asks for no vibration gives none', (tester) async {
    // Arrange
    final vibrations = _recordVibrations(tester);
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () {}),
    );

    // Act
    await tester.tap(find.byKey(_child));

    // Assert
    expect(vibrations, isEmpty);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('takes the size given, else the one of its child, at least its smallest side', (tester) async {
    // Act
    await _pump(
      tester: tester,
      pressable: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _pressable(width: 200, height: 60, color: const Color(0xFF00FF00)),
          _pressable(),
          _pressable(minSize: 48),
        ],
      ),
    );

    // Assert
    final pressables = find.byType(RawPressable);
    expect(
      <Size>[for (var index = 0; index < 3; index++) tester.getSize(pressables.at(index))],
      const <Size>[Size(200, 60), Size(100, 40), Size(100, 48)],
    );
    expect(tester.getCenter(find.byKey(_child).last).dy, tester.getCenter(pressables.last).dy);
  });

  for (final family in pointerFamilies) {
    testWidgets('follows the family of the theme on screen: the hand in a ${family.name} app on any system', (
      tester,
    ) async {
      // Arrange
      showFamily(family);
      await _pump(
        tester: tester,
        pressable: _pressable(onTap: () {}),
      );

      // Act
      final cursor = await _cursorOver(tester);

      // Assert
      expect(cursor, SystemMouseCursors.click);
    });
  }

  testWidgets('follows the family of the theme on screen: no cursor and a vibration in a mobile app on a computer', (
    tester,
  ) async {
    // Arrange
    showFamily(PlatformFamily.mobile);
    final vibrations = _recordVibrations(tester);
    await _pump(
      tester: tester,
      pressable: _pressable(onTap: () {}, isHapticFeedbackOn: true),
    );

    // Act
    await tester.tap(find.byKey(_child));

    // Assert
    expect(find.descendant(of: find.byType(RawPressable), matching: find.byType(MouseRegion)), findsNothing);
    expect(vibrations, <String>['HapticFeedbackType.mediumImpact']);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('a style gives the background, the overlay, the shape, the size and the opacity', (tester) async {
    // Arrange
    const style = SurfaceStyle(
      background: BackgroundFacet(fill: States.all(Fill.color(Color(0xFF112233)))),
      feedback: FeedbackFacet(
        effects: <FeedbackEffect>[
          ScaleFeedback(scale: 0.9),
          OverlayFeedback(
            color: StateValues(normal: _none, pressed: Color(0x33000000)),
          ),
        ],
      ),
      shape: ShapeFacet(shape: States.all(PillShape())),
      sizing: SizingFacet(width: 120, height: 50, isMinTargetKept: true),
      effects: EffectsFacet(opacity: States(normal: 1, disabled: 0.2)),
    );
    await _pump(
      tester: tester,
      pressable: RawPressable(
        onTap: () {},
        style: style,
        child: const SizedBox(key: _child, width: 10, height: 10),
      ),
    );

    // Act
    final gesture = await tester.startGesture(tester.getCenter(find.byKey(_child)));
    await tester.pump(kPressTimeout);
    final held = _overlayOf(tester);
    await gesture.up();
    await tester.pump();
    await _pump(
      tester: tester,
      pressable: RawPressable(
        onTap: () {},
        isEnabled: false,
        style: style,
        child: const SizedBox(key: _child, width: 10, height: 10),
      ),
    );

    // Assert
    expect(held, const Color(0x33000000));
    expect(find.descendant(of: find.byType(RawPressable), matching: find.byType(ClipPath)), findsOneWidget);
    expect(_paintOf(tester).look.fill, const Fill.color(Color(0xFF112233)));
    expect(tester.getSize(find.byType(SizedBox).first).width, 120);
    expect(tester.widget<Opacity>(find.byType(Opacity)).opacity, 0.2);
  });

  testWidgets('a style vibrates as its haptics say on a phone, and not at all for a trigger they leave out', (
    tester,
  ) async {
    // Arrange
    final vibrations = _recordVibrations(tester);
    const style = SurfaceStyle(
      haptics: HapticsFacet(
        rules: <HapticRule>[HapticRule(trigger: HapticTrigger.tap, kind: HapticKind.heavy)],
      ),
    );
    await _pump(
      tester: tester,
      pressable: RawPressable(
        onTap: () {},
        onLongPress: () {},
        style: style,
        child: const SizedBox(key: _child, width: 100, height: 40),
      ),
    );

    // Act
    await tester.tap(find.byKey(_child));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.longPress(find.byKey(_child));
    await tester.pumpAndSettle();

    // Assert
    expect(vibrations, <String>['HapticFeedbackType.heavyImpact']);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('a style gives the cursors of its pointer on a computer', (tester) async {
    // Arrange
    const style = SurfaceStyle(
      pointer: PointerFacet(
        cursor: States(normal: SystemMouseCursors.grab, disabled: SystemMouseCursors.forbidden),
      ),
    );
    Widget pressable(bool isEnabled) => RawPressable(
      onTap: () {},
      isEnabled: isEnabled,
      style: style,
      child: const SizedBox(key: _child, width: 100, height: 40),
    );
    await _pump(tester: tester, pressable: pressable(true));

    // Act
    final enabled = await _cursorOver(tester);
    await _pump(tester: tester, pressable: pressable(false));
    await tester.pump();
    final disabled = RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1);

    // Assert
    expect(enabled, SystemMouseCursors.grab);
    expect(disabled, SystemMouseCursors.forbidden);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
}
