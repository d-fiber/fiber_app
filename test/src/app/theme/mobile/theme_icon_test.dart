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

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter/widgets.dart' show IconData;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Icons;

IconGlyph _glyph(IconData data) => IconGlyph(data, scale: 1);

void main() {
  group('ThemeIcon of mobile', () {
    testWidgets('gives the glyph of iOS on iOS and of Android on Android', variant: TargetPlatformVariant.mobile(), (
      tester,
    ) async {
      // Arrange
      const icon = FamilyIcons.heartFill;

      // Act
      final glyph = icon.glyph;

      // Assert
      final isApple = DevicePlatform.current.isApple;
      expect(glyph.data, isApple ? CupertinoIcons.heart_fill : Icons.favorite);
      expect(glyph, isApple ? icon.ios : icon.android);
    });

    test('all gives one glyph on both systems', () {
      // Arrange
      const glyph = IconGlyph(Icons.star, scale: 1.3);

      // Act
      const icon = ThemeIcon.all(glyph);

      // Assert
      expect(icon.android, glyph);
      expect(icon.ios, glyph);
    });
  });

  group('FamilyIcons of mobile', () {
    test('draws every icon with a Material glyph on Android and a Cupertino glyph on iOS', () {
      // Arrange
      const icons = FamilyIcons.values;

      // Act
      final android = icons.map((icon) => icon.android.data.fontFamily).toSet();
      final ios = icons.map((icon) => icon.ios.data.fontFamily).toSet();

      // Assert
      expect(android, <String>{'MaterialIcons', 'MaterialSymbolsOutlined', 'MaterialSymbolsRounded'});
      expect(ios, <String>{'CupertinoIcons'});
    });

    test('gives every glyph a scale', () {
      // Arrange
      const icons = FamilyIcons.values;

      // Act
      final scales = icons.expand((icon) => <double>[icon.android.scale, icon.ios.scale]);

      // Assert
      expect(scales, everyElement(inInclusiveRange(0.5, 3)));
    });
  });

  group('ThemeIcon of mobile as a value', () {
    test('all gives one glyph to Android and iOS', () {
      // Arrange
      final glyph = _glyph(Icons.favorite);

      // Act
      final icon = ThemeIcon.all(glyph);

      // Assert
      expect(icon.android, glyph);
      expect(icon.ios, glyph);
    });

    test('equals an icon of the same two glyphs, with the same hash', () {
      // Arrange
      final icon = ThemeIcon(android: _glyph(Icons.favorite), ios: _glyph(CupertinoIcons.heart));

      // Act
      final same = ThemeIcon(android: _glyph(Icons.favorite), ios: _glyph(CupertinoIcons.heart));

      // Assert
      expect(same, icon);
      expect(same.hashCode, icon.hashCode);
    });

    test('tells apart icons that differ on one system and names each system', () {
      // Arrange
      final icon = ThemeIcon(android: _glyph(Icons.favorite), ios: _glyph(CupertinoIcons.heart));

      // Act
      final other = ThemeIcon.all(_glyph(Icons.favorite));

      // Assert
      expect(other, isNot(icon));
      expect(other.toString(), allOf(contains('android:'), contains('ios:')));
    });
  });
}
