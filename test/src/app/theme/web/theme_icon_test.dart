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
import 'package:fiber_app/theme/web.dart';
import 'package:flutter/widgets.dart' show IconData;
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_test/flutter_test.dart';

IconGlyph _glyph(IconData data) => IconGlyph(data, scale: 1);

void main() {
  group('ThemeIcon of the web', () {
    testWidgets('gives its one glyph whatever system the browser runs on', variant: TargetPlatformVariant.all(), (
      tester,
    ) async {
      // Arrange
      const icon = FamilyIcons.heart;

      // Act
      final glyph = icon.glyph;

      // Assert
      expect(glyph.data, LucideIcons.heart);
    });
  });

  group('FamilyIcons of the web', () {
    test('draws every icon with a Lucide glyph', () {
      // Arrange
      const icons = FamilyIcons.values;

      // Act
      final families = icons.map((icon) => icon.glyph.data.fontFamily).toSet();

      // Assert
      expect(families, <String>{'lucide'});
    });
  });

  group('ThemeIcon of the web as a value', () {
    test('equals an icon of the same glyph, with the same hash', () {
      // Arrange
      final icon = ThemeIcon.all(_glyph(LucideIcons.heart));

      // Act
      final same = ThemeIcon.all(_glyph(LucideIcons.heart));

      // Assert
      expect(same, icon);
      expect(same.hashCode, icon.hashCode);
    });

    test('tells apart icons of another glyph and names its glyph', () {
      // Arrange
      final icon = ThemeIcon.all(_glyph(LucideIcons.heart));

      // Act
      final other = ThemeIcon.all(_glyph(LucideIcons.star));

      // Assert
      expect(other, isNot(icon));
      expect(other.toString(), contains('glyph:'));
    });
  });
}
