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

import 'dart:io' show Platform;

import 'package:fiber_app/mobile.dart';
import 'package:fiber_app/src/theme/families/desktop/family_icons.g.dart' as desktop;
import 'package:fiber_app/src/theme/families/mobile/family_icons.g.dart' as mobile;
import 'package:fiber_app/src/theme/families/web/family_icons.g.dart' as web;
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:flutter/widgets.dart' show Center, Directionality, Size, TextDirection, Transform;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Icon, IconData, Icons;

import '../../../../../tool/icons/font_outlines.dart';
import '../../../../../tool/icons/glyph_ink.dart';
import '../../../../../tool/icons/glyph_sets.dart';
import '../../../../../tool/icons/outline_reach.dart';

const MobileValue<IconGlyph> _star = MobileValue<IconGlyph>(
  android: IconGlyph(data: Icons.star, scale: 1.5),
  ios: IconGlyph(
    data: IconData(0xf4b3, fontFamily: 'CupertinoIcons', fontPackage: 'cupertino_icons'),
    scale: 1.2,
  ),
);

const IconGlyph _starOnIos = IconGlyph(
  data: IconData(0xf4b3, fontFamily: 'CupertinoIcons', fontPackage: 'cupertino_icons'),
  scale: 1.2,
);

Future<void> _pump({required WidgetTester tester, required Widget icon}) =>
    tester.pumpWidget(Directionality(textDirection: TextDirection.ltr, child: icon));

double _scaleOf(WidgetTester tester) => tester.widget<Transform>(find.byType(Transform)).transform.getMaxScaleOnAxis();

/// Every tenth icon of [values], so that the sample covers the whole catalog in a few seconds.
List<IconGlyph> _sample(List<IconGlyph> values) => <IconGlyph>[
  for (var index = 0; index < values.length; index += 10) values[index],
];

void main() {
  group('RawIcon', () {
    testWidgets(
      'draws the glyph of iOS at its size, color and scale on iOS',
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      (tester) async {
        // Act
        await _pump(
          tester: tester,
          icon: RawIcon(icon: _star.current, size: 30, color: const Color(0xFF112233)),
        );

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
      await _pump(
        tester: tester,
        icon: RawIcon(icon: _star.current, size: 24, color: const Color(0xFF000000)),
      );

      // Assert
      expect(tester.widget<Icon>(find.byType(Icon)).icon, Icons.star);
      expect(_scaleOf(tester), 1.5);
    });

    testWidgets('draws the glyph as its font does when isScaleUsed is off', (tester) async {
      // Arrange
      const icon = RawIcon(icon: _starOnIos, size: 24, color: Color(0xFF000000), isScaleUsed: false);

      // Act
      await _pump(tester: tester, icon: icon);

      // Assert
      expect(_scaleOf(tester), 1);
    });

    testWidgets('gives a screen reader its label and keeps the square of its size', (tester) async {
      // Arrange
      const icon = RawIcon(icon: _starOnIos, size: 24, color: Color(0xFF000000), semanticLabel: 'Favorite');

      // Act
      await _pump(
        tester: tester,
        icon: const Center(child: icon),
      );

      // Assert
      expect(find.bySemanticsLabel('Favorite'), findsOneWidget);
      expect(tester.getSize(find.byType(Icon)), const Size(24, 24));
    });

    group('grows each glyph until its ink touches the edge of its square', () {
      late GlyphSets sets;
      late Map<GlyphSet, FontOutlines> fonts;

      setUpAll(() {
        sets = GlyphSets.read();
        fonts = <GlyphSet, FontOutlines>{for (final set in GlyphSet.values) set: FontOutlines.parse(sets.fontOf(set))};
      });

      /// The glyphs of [glyphs] whose outline, grown by their scale, ends
      /// further than 1 % of the side from the edge of the square, on a
      /// system that lays lines out as Apple does when [isApple].
      List<String> astray({required Iterable<IconGlyph> glyphs, required bool isApple}) => <String>[
        for (final glyph in glyphs)
          if (_reachOf(glyph: glyph, fonts: fonts, isApple: isApple) case final reach
              when (reach - GlyphInk.side / 2).abs() > GlyphInk.side * 0.01)
            '${glyph.data.fontFamily} ${glyph.data.codePoint.toRadixString(16)}: $reach',
      ];

      test('in the outline of every glyph of mobile, on Android and on iOS', () {
        // Arrange
        const icons = mobile.FamilyIcons.values;

        // Act
        final android = astray(glyphs: icons.map((icon) => icon.android), isApple: false);
        final ios = astray(glyphs: icons.map((icon) => icon.ios), isApple: true);

        // Assert
        expect(android, isEmpty);
        expect(ios, isEmpty);
      });

      test('in the outline of every glyph of desktop, on macOS, Windows and Linux', () {
        // Arrange
        const icons = desktop.FamilyIcons.values;

        // Act
        final macos = astray(glyphs: icons.map((icon) => icon.macos), isApple: true);
        final windows = astray(glyphs: icons.map((icon) => icon.windows), isApple: false);
        final linux = astray(glyphs: icons.map((icon) => icon.linux), isApple: false);

        // Assert
        expect(macos, isEmpty);
        expect(windows, isEmpty);
        expect(linux, isEmpty);
      });

      test('in the outline of every glyph of the web', () {
        // Arrange
        const icons = web.FamilyIcons.values;

        // Act
        final browsers = astray(glyphs: icons, isApple: false);

        // Assert
        expect(browsers, isEmpty);
      });

      testWidgets(
        'by drawing the outline grown by its scale, on every system',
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
            TargetPlatform.macOS ||
            TargetPlatform.windows ||
            TargetPlatform.linux => desktop.FamilyIcons.values.map((icon) => icon.current).toList(),
            _ => mobile.FamilyIcons.values.map((icon) => icon.current).toList(),
          });
          final gaps = <String>[];

          // Act
          for (final glyph in icons) {
            final ink = await GlyphInk.measure(
              tester,
              RawIcon(icon: glyph, size: GlyphInk.side, color: const Color(0xFF000000)),
            );
            final outline = _reachOf(glyph: glyph, fonts: fonts, isApple: Platform.isMacOS);
            if ((ink.reach - outline).abs() > 1.5) {
              gaps.add('${glyph.data.codePoint.toRadixString(16)}: ${ink.reach}, $outline');
            }
          }

          // Assert
          expect(gaps, isEmpty);
        },
      );
    });
  });
}

/// How far the outline of [glyph], grown by its scale, reaches from the
/// middle of the square of [GlyphInk.side] pixels, from its font in [fonts].
double _reachOf({required IconGlyph glyph, required Map<GlyphSet, FontOutlines> fonts, required bool isApple}) =>
    outlineReach(
      font: fonts[GlyphSet.of(glyph.data)]!,
      codePoint: glyph.data.codePoint,
      side: GlyphInk.side,
      isApple: isApple,
    ) *
    glyph.scale;
