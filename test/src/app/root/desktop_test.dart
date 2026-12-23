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

import 'package:fiber_app/desktop.dart';
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/services.dart' show SystemChannels;

/// A router of one page, disposed at the end of the test, as the app
/// owns its router.
AppRouter _router() {
  final router = AppRouter(
    initialLocation: '/home',
    routes: [ViewRoute(path: '/home', view: Center, build: (_) => const Center())],
  );
  addTearDown(router.dispose);
  return router;
}

String _title() => 'Tasks';

/// The orientations the app asks the system for, recorded until the end
/// of the test.
List<Object?> _orientationCalls(WidgetTester tester) {
  final calls = <Object?>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
    if (call.method == 'SystemChrome.setPreferredOrientations') calls.add(call.arguments);
    return null;
  });
  addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
  return calls;
}

void main() {
  group('Desktop', () {
    testWidgets('builds the pages of its router', (tester) async {
      // Act
      await tester.pumpWidget(Desktop(router: _router(), title: _title));
      await tester.pumpAndSettle();

      // Assert
      expect(find.byType(Center), findsOneWidget);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

    testWidgets('shows the standard desktop theme when given none', (tester) async {
      // Act
      await tester.pumpWidget(Desktop(router: _router(), title: _title));

      // Assert
      expect(ShownTheme.current.theme, same(BaseTheme.standard));
      expect(ShownTheme.current.family, PlatformFamily.desktop);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

    testWidgets('shows the desktop theme it is given', (tester) async {
      // Arrange
      const theme = BaseTheme.standard;

      // Act
      await tester.pumpWidget(Desktop(router: _router(), title: _title, theme: theme));

      // Assert
      expect(ShownTheme.current.theme, same(theme));
      expect(ShownTheme.current.theme, isA<BaseTheme>());
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

    testWidgets('asks no orientation, even on a phone', (tester) async {
      // Arrange
      final calls = _orientationCalls(tester);

      // Act
      await tester.pumpWidget(Desktop(router: _router(), title: _title));

      // Assert
      expect(calls, isEmpty);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));
  });
}
