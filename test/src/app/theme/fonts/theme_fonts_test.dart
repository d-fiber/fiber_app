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
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MobileFonts', () {
    test('writes every style in the family of the theme', () {
      // Arrange
      const fonts = MobileFonts(family: GenAssetFont('Inter'));

      // Act
      final body = fonts.resolve(FiberPlatform.android).body1;

      // Assert
      expect(body.fontFamily, 'Inter');
      expect(body.fontSize, 17);
      expect(body.fontWeight, FontWeight.w400);
    });

    test('leaves the family to the system with FontFamily.system', () {
      // Arrange
      const fonts = MobileFonts(family: FontFamily.system);

      // Act
      final title = fonts.resolve(FiberPlatform.android).title1;

      // Assert
      expect(title.fontFamily, isNull);
      expect(title.fontSize, 28);
    });

    testWidgets('writes the styles in a font of Google Fonts', (tester) async {
      // Arrange
      const fonts = MobileFonts(family: FontFamily.inter);

      // Act
      final body = fonts.resolve(FiberPlatform.ios).body1;

      // Assert
      expect(body.fontFamily, 'Inter_regular');
      expect(body.fontFamilyFallback, <String>['Inter']);
      expect(body.fontSize, 17);
    });

    test('keeps the family of a style that names its own', () {
      // Arrange
      const fonts = MobileFonts(
        family: GenAssetFont('Inter'),
        display: MobileFont.all(ThemeFont(size: 40, weight: FontWeight.w800, family: GenAssetFont('Lora'))),
      );

      // Act
      final display = fonts.resolve(FiberPlatform.ios).display;

      // Assert
      expect(display.fontFamily, 'Lora');
      expect(display.fontSize, 40);
    });

    test('follows the scale of iOS from caption 2 to display', () {
      // Arrange
      final fonts = const MobileFonts(family: FontFamily.system).resolve(FiberPlatform.ios);

      // Act
      final scale = <TextStyle>[
        fonts.caption2,
        fonts.caption1,
        fonts.caption1Strong,
        fonts.body2,
        fonts.body2Strong,
        fonts.body1,
        fonts.body1Strong,
        fonts.title3,
        fonts.title2,
        fonts.title1,
        fonts.largeTitle,
        fonts.display,
      ];

      // Assert
      expect([for (final style in scale) style.fontSize], <double>[12, 13, 13, 15, 15, 17, 17, 20, 22, 28, 34, 60]);
      expect(
        [for (final style in scale) style.fontWeight?.value],
        <int>[400, 400, 600, 400, 600, 400, 600, 600, 600, 700, 700, 700],
      );
      expect(fonts.largeTitle.height, 41 / 34);
    });

    test('gives the iOS style on Apple devices and the Android one elsewhere', () {
      // Arrange
      const fonts = MobileFonts(
        family: FontFamily.system,
        body1: MobileFont(android: ThemeFont(size: 16), ios: ThemeFont(size: 17)),
      );

      // Act
      final sizes = [for (final platform in FiberPlatform.values) fonts.resolve(platform).body1.fontSize];

      // Assert
      expect(sizes, <double>[16, 17, 17, 16, 16]);
    });
  });

  group('DesktopFonts', () {
    test('follows the scale of macOS from caption 1 to display', () {
      // Arrange
      final fonts = const DesktopFonts(family: FontFamily.system).resolve(FiberPlatform.windows);

      // Act
      final scale = <TextStyle>[
        fonts.caption1,
        fonts.caption1Strong,
        fonts.body1,
        fonts.body1Strong,
        fonts.subtitle2,
        fonts.subtitle1,
        fonts.title3,
        fonts.title3Strong,
        fonts.title2,
        fonts.title2Strong,
        fonts.title1,
        fonts.title1Strong,
        fonts.largeTitle,
        fonts.display,
      ];

      // Assert
      expect(
        [for (final style in scale) style.fontSize],
        <double>[10, 10, 13, 13, 11, 13, 15, 15, 17, 17, 22, 22, 26, 30],
      );
      expect(
        [for (final style in scale) style.fontWeight?.value],
        <int>[400, 600, 400, 600, 400, 700, 400, 600, 400, 700, 400, 700, 400, 700],
      );
    });

    test('keeps a style given for one computer', () {
      // Arrange
      const fonts = DesktopFonts(
        family: FontFamily.system,
        title1: DesktopFont(
          macos: ThemeFont(size: 20, weight: FontWeight.w700),
          windows: ThemeFont(size: 24, weight: FontWeight.w700),
          linux: ThemeFont(size: 22, weight: FontWeight.w700),
        ),
      );

      // Act
      final linux = fonts.resolve(FiberPlatform.linux).title1;

      // Assert
      expect(linux.fontSize, 22);
    });
  });

  group('WebFonts', () {
    test('follows its scale from caption 2 to display', () {
      // Arrange
      final fonts = const WebFonts(family: FontFamily.system).resolve(FiberPlatform.macos);

      // Act
      final scale = <TextStyle>[
        fonts.caption2,
        fonts.caption2Strong,
        fonts.caption1,
        fonts.caption1Strong,
        fonts.caption1Stronger,
        fonts.body1,
        fonts.body1Strong,
        fonts.body1Stronger,
        fonts.subtitle2,
        fonts.subtitle2Stronger,
        fonts.subtitle1,
        fonts.title3,
        fonts.title2,
        fonts.title1,
        fonts.largeTitle,
        fonts.display,
      ];

      // Assert
      expect(
        [for (final style in scale) style.fontSize],
        <double>[10, 10, 12, 12, 12, 14, 14, 14, 16, 16, 20, 24, 28, 32, 40, 68],
      );
      expect(fonts.display.height, 92 / 68);
      expect(fonts.body1Stronger.fontWeight, FontWeight.w700);
    });

    test('gives one style in every browser', () {
      // Arrange
      const fonts = WebFonts(family: GenAssetFont('Inter'));

      // Act
      final sizes = [for (final platform in FiberPlatform.values) fonts.resolve(platform).body1.fontSize];

      // Assert
      expect(sizes, <double>[14, 14, 14, 14, 14]);
    });
  });

  test('a strong font stops at the heaviest weight', () {
    // Arrange
    const font = ThemeFont(size: 12, weight: FontWeight.w800);

    // Act
    final strong = font.strong;

    // Assert
    expect(strong.weight, FontWeight.w900);
    expect(strong.size, 12);
  });
}
