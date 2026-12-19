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

import 'package:fiber_app/testing.dart';
import 'package:fiber_app_example/main.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

void main() {
  group('widgetsExample', () {
    testWidgets('names the system it behaves like', (tester) async {
      await tester.pumpAppRoot(widgetsExample());
      await tester.pumpAndSettle();

      expect(find.text('Behaves like linux'), findsOneWidget);
    }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

    testWidgets(
      'opens a row and goes back with Command+[ on macOS',
      (tester) async {
        await tester.pumpAppRoot(widgetsExample());
        await tester.pumpAndSettle();
        await tester.tap(find.text('Row 3'));
        await tester.pumpAndSettle();
        final opened = find.text('Go back with ⌘[, or tap here').evaluate().length;

        await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.bracketLeft);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
        await tester.pumpAndSettle();

        expect(opened, 1);
        expect(find.text('Row 3'), findsOneWidget);
        expect(find.textContaining('Go back'), findsNothing);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.macOS),
      skip: kIsWeb,
    );

    testWidgets('plays a haptic of the list of haptics and sounds', (tester) async {
      final calls = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'HapticFeedback.vibrate') calls.add('${call.arguments}');
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
      await tester.pumpAppRoot(widgetsExample());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Haptics and sounds'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Haptic heavy'));
      await tester.pump();

      expect(calls, <String>['HapticFeedbackType.heavyImpact']);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));

    testWidgets('goes back with a tap on iOS', (tester) async {
      await tester.pumpAppRoot(widgetsExample());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Row 2'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Go back with a tap here'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Go back'), findsNothing);
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
  });
}
