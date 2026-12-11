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
import 'package:fiber_app/src/app/theme/desktop/fiber_icons.g.dart' as desktop;
import 'package:fiber_app/src/app/theme/mobile/fiber_icons.g.dart' as mobile;
import 'package:fiber_app/src/app/theme/mobile/theme_icon.dart';
import 'package:fiber_app/src/app/theme/web/fiber_icons.g.dart' as web;
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:flutter/material.dart' show Icon, IconData, Icons;
import 'package:flutter/widgets.dart' show Center, Directionality, Size, TextDirection, Transform;
import 'package:flutter_test/flutter_test.dart';

import '../../../../tool/icons/glyph_ink.dart';
import '../../../../tool/icons/glyph_sets.dart';

const ThemeIcon _star = ThemeIcon(
  android: IconGlyph(Icons.star, scale: 1.5),
  ios: IconGlyph(IconData(0xf4b3, fontFamily: 'CupertinoIcons', fontPackage: 'cupertino_icons'), scale: 1.2),
);

Future<void> _pump(WidgetTester tester, Widget icon) =>
    tester.pumpWidget(Directionality(textDirection: TextDirection.ltr, child: icon));

double _scaleOf(WidgetTester tester) => tester.widget<Transform>(find.byType(Transform)).transform.getMaxScaleOnAxis();

/// Every fifth icon of [values], so that the sample covers the whole catalog in a few seconds.
List<FamilyIcon> _sample(List<FamilyIcon> values) => <FamilyIcon>[
  for (var index = 0; index < values.length; index += 5) values[index],
];

void main() {
  group('FiberIcon', () {
    testWidgets(
      'draws the glyph of iOS at its size, color and scale on iOS',
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      (tester) async {
        // Act
        await _pump(tester, const FiberIcon(_star, size: 30, color: Color(0xFF112233)));

        // Assert
        final icon = tester.widget<Icon>(find.byType(Icon));
        expect(icon.icon, _star.ios.data);
        expect(icon.size, 30);
        expect(icon.color, const Color(0xFF112233));
        expect(_scaleOf(tester), 1.2);
      },
    );

    testWidgets('draws the glyph of Android on Android', variant: TargetPlatformVariant.only(TargetPlatform.android), (
      tester,
    ) async {
      // Act
      await _pump(tester, const FiberIcon(_star, size: 24, color: Color(0xFF000000)));

      // Assert
      expect(tester.widget<Icon>(find.byType(Icon)).icon, Icons.star);
      expect(_scaleOf(tester), 1.5);
    });

    testWidgets('draws the glyph as its font does when isScaleUsed is off', (tester) async {
      // Arrange
      const icon = FiberIcon(_star, size: 24, color: Color(0xFF000000), isScaleUsed: false);

      // Act
      await _pump(tester, icon);

      // Assert
      expect(_scaleOf(tester), 1);
    });

    testWidgets('gives a screen reader its label and keeps the square of its size', (tester) async {
      // Arrange
      const icon = FiberIcon(_star, size: 24, color: Color(0xFF000000), semanticLabel: 'Favorite');

      // Act
      await _pump(tester, const Center(child: icon));

      // Assert
      expect(find.bySemanticsLabel('Favorite'), findsOneWidget);
      expect(tester.getSize(find.byType(Icon)), const Size(24, 24));
    });

    group('grows each glyph until its ink touches the edge of its square', () {
      late GlyphSets sets;

      setUpAll(() => sets = GlyphSets.read());

      testWidgets(
        'on every system',
        timeout: const Timeout(Duration(minutes: 2)),
        variant: const TargetPlatformVariant(<TargetPlatform>{
          TargetPlatform.android,
          TargetPlatform.iOS,
          TargetPlatform.macOS,
          TargetPlatform.windows,
          TargetPlatform.linux,
        }),
        (tester) async {
          // Arrange
          await tester.runAsync(sets.load);
          useMeasuringView(tester);
          final icons = _sample(switch (defaultTargetPlatform) {
            TargetPlatform.macOS || TargetPlatform.windows || TargetPlatform.linux => desktop.FiberIcons.values,
            _ => mobile.FiberIcons.values,
          });
          final reaches = <double>[];

          // Act
          for (final icon in icons) {
            final ink = await GlyphInk.measure(
              tester,
              FiberIcon(icon, size: GlyphInk.side, color: const Color(0xFF000000)),
            );
            reaches.add(ink.reach);
          }

          // Assert
          for (final reach in reaches) {
            expect(reach, closeTo(GlyphInk.side / 2, GlyphInk.side * 0.01));
          }
        },
      );

      testWidgets('on the web', timeout: const Timeout(Duration(minutes: 2)), (tester) async {
        // Arrange
        await tester.runAsync(sets.load);
        useMeasuringView(tester);
        final icons = _sample(web.FiberIcons.values);
        final reaches = <double>[];

        // Act
        for (final icon in icons) {
          final ink = await GlyphInk.measure(
            tester,
            FiberIcon(icon, size: GlyphInk.side, color: const Color(0xFF000000)),
          );
          reaches.add(ink.reach);
        }

        // Assert
        for (final reach in reaches) {
          expect(reach, closeTo(GlyphInk.side / 2, GlyphInk.side * 0.01));
        }
      });
    });
  });
}
