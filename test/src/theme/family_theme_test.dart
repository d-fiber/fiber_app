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
import 'package:fiber_app/src/app/root/desktop.dart';
import 'package:fiber_app/src/app/root/web.dart';
import 'package:fiber_app/src/theme/families/desktop/base_theme.dart' as desktop;
import 'package:fiber_app/src/theme/families/mobile/base_theme.dart' as mobile;
import 'package:fiber_app/src/theme/families/web/base_theme.dart' as web;
import 'package:fiber_app/testing.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter/widgets.dart' show Builder, ScrollBehavior, ScrollConfiguration, WidgetState;
import 'package:material_ui/material_ui.dart' show Text, Theme, ThemeData;

/// What the pages below `App` read of the theme: the theme of
/// Material and the behavior of the lists.
final class _Read {
  ThemeData? material;
  ScrollBehavior? scroll;
}

Future<_Read> _pump({required WidgetTester tester, AppTheme? theme}) async {
  final read = _Read();
  final router = AppRouter(
    initialLocation: '/home',
    routes: [
      ViewRoute(
        path: '/home',
        view: Text,
        build: (_) => Builder(
          builder: (context) {
            read
              ..material = Theme.of(context)
              ..scroll = ScrollConfiguration.of(context);
            return const Text('home');
          },
        ),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpApp(switch (theme) {
    final desktop.BaseTheme theme => Desktop(router: router, title: () => 'Home', theme: theme),
    final web.BaseTheme theme => Web(router: router, title: () => 'Home', theme: theme),
    final mobile.BaseTheme theme => App(router: router, title: () => 'Home', theme: theme),
    _ => App(router: router, title: () => 'Home'),
  });
  await tester.pumpAndSettle();
  return read;
}

void main() {
  group('FamilyTheme', () {
    testWidgets('draws the scroll bars of the pages at the thickness of the interaction', (tester) async {
      // Act
      final read = await _pump(tester: tester, theme: desktop.BaseTheme.standard);

      // Assert
      final scroll = read.scroll;
      expect(scroll, isA<PlatformScrollBehavior>());
      expect((scroll! as PlatformScrollBehavior).scrollbarThickness, 8);
      expect((scroll as PlatformScrollBehavior).platform, DevicePlatform.macos);
    }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

    testWidgets('gives the scroll bars of Material the thickness of the interaction', (tester) async {
      // Act
      final read = await _pump(tester: tester, theme: mobile.BaseTheme.standard);

      // Assert
      final thickness = read.material?.scrollbarTheme.thickness?.resolve(<WidgetState>{});
      expect(thickness, 4);
    });

    testWidgets('gives the widgets of Material the colors of the interaction', (tester) async {
      // Arrange
      const brand = Color(0xFFFA062B);

      // Act
      final read = await _pump(tester: tester, theme: web.BaseTheme.standard);

      // Assert
      final material = read.material;
      expect(material?.highlightColor, brand.withValues(alpha: 0.16));
      expect(material?.splashColor, brand.withValues(alpha: 0.16));
      expect(material?.hoverColor, brand.withValues(alpha: 0.08));
      expect(material?.focusColor, brand.withValues(alpha: 0.12));
    });

    testWidgets('the standard theme of each family holds the scroll bars fiber create writes', (tester) async {
      // Arrange
      final thicknesses = <double?>[];

      // Act
      for (final theme in <AppTheme>[mobile.BaseTheme.standard, desktop.BaseTheme.standard, web.BaseTheme.standard]) {
        final read = await _pump(tester: tester, theme: theme);
        thicknesses.add(read.material?.scrollbarTheme.thickness?.resolve(<WidgetState>{}));
      }

      // Assert
      expect(thicknesses, <double>[4, 8, 8]);
    });
  });
}
