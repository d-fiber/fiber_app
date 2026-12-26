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
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

final ValueNotifier<Widget> _shown = ValueNotifier<Widget>(const SizedBox());

/// Shows [surface] in the middle of a screen of 400 by 600, with the keys of an app, an overlay and [media].
///
/// The overlay builds its entry once, so the surface reaches it through a notifier and a later call shows the new one.
Future<void> pumpSurface({required WidgetTester tester, required Widget surface, MediaQueryData? media}) {
  _shown.value = surface;
  return tester.pumpWidget(
    MediaQuery(
      data: media ?? const MediaQueryData(size: Size(400, 600)),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Shortcuts(
          shortcuts: WidgetsApp.defaultShortcuts,
          child: Actions(
            actions: WidgetsApp.defaultActions,
            child: Overlay(
              initialEntries: <OverlayEntry>[
                OverlayEntry(
                  builder: (_) => FocusScope(
                    autofocus: true,
                    child: Center(
                      child: ValueListenableBuilder<Widget>(valueListenable: _shown, builder: (_, shown, _) => shown),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

/// The key of the content of the surfaces of the tests.
const Key contentKey = Key('content');

/// A content of 100 by 40.
const Widget content = SizedBox(key: contentKey, width: 100, height: 40);

/// What the only surface paints now.
SurfacePaint paintOf(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.descendant(of: find.byType(RawSurface), matching: find.byType(CustomPaint)))
    .map((paint) => paint.foregroundPainter)
    .whereType<SurfaceFrontPainter>()
    .first
    .surface;

/// The cursor the mouse shows once it moved over the content.
Future<MouseCursor?> cursorOver(WidgetTester tester) async {
  final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
  addTearDown(mouse.removePointer);
  await mouse.addPointer(location: Offset.zero);
  await mouse.moveTo(tester.getCenter(find.byKey(contentKey)));
  await tester.pump();
  return RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1);
}

/// Records the calls the app makes to the platform channel, such as vibrations and sounds.
List<String> recordPlatformCalls(WidgetTester tester) {
  final calls = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'HapticFeedback.vibrate' || call.method == 'SystemSound.play') {
      calls.add('${call.method} ${call.arguments}');
    }
    return null;
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
  return calls;
}
