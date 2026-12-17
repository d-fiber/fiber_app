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
import 'package:fiber_app/src/app/theme/mobile/family_icons.g.dart' as mobile;
import 'package:fiber_app/theme/desktop.dart';
import 'package:flutter/widgets.dart' show IconData;
import 'package:flutter_test/flutter_test.dart';

IconGlyph _glyph(IconData data) => IconGlyph(data, scale: 1);

void main() {
  group('ThemeIcon of desktop', () {
    testWidgets(
      'gives the glyph of macOS on a Mac, of Windows on Windows and of Linux on Linux',
      variant: TargetPlatformVariant.desktop(),
      (tester) async {
        // Arrange
        const icon = FamilyIcons.heartFill;

        // Act
        final glyph = icon.glyph;

        // Assert
        final expected = switch (DevicePlatform.current) {
          DevicePlatform.macos || DevicePlatform.ios => icon.macos,
          DevicePlatform.windows || DevicePlatform.android => icon.windows,
          DevicePlatform.linux => icon.linux,
        };
        expect(glyph, expected);
      },
    );

    test('draws the glyph of macOS with the Cupertino glyph of the same name', () {
      // Arrange
      const icon = FamilyIcons.heartFill;

      // Act
      final data = icon.macos.data;

      // Assert
      expect(data, CupertinoIcons.heart_fill);
    });
  });

  group('FamilyIcons of desktop', () {
    test('has a Cupertino, a Fluent and a Yaru glyph for every icon, never one for another', () {
      // Arrange
      const icons = FamilyIcons.values;

      // Act
      final macos = icons.map((icon) => icon.macos.data.fontFamily).toSet();
      final windows = icons.map((icon) => icon.windows.data.fontFamily).toSet();
      final linux = icons.map((icon) => icon.linux.data.fontFamily).toSet();

      // Assert
      expect(macos, <String>{'CupertinoIcons'});
      expect(windows, <String>{'FluentSystemIcons-Regular', 'FluentSystemIcons-Filled'});
      expect(linux, <String>{'YaruIcons'});
      expect(icons.map((icon) => icon.linux.data.fontPackage).toSet(), <String>{'fiber_app'});
    });

    test('keeps only icons of the catalog of mobile, with the same Cupertino glyphs', () {
      // Arrange
      final mobileGlyphs = mobile.FamilyIcons.values.map((icon) => icon.ios.data).toSet();

      // Act
      final macos = FamilyIcons.values.map((icon) => icon.macos.data).toList();

      // Assert
      expect(mobileGlyphs.containsAll(macos), isTrue);
    });
  });

  group('ThemeIcon of desktop as a value', () {
    test('all gives one glyph to macOS, Windows and Linux', () {
      // Arrange
      final glyph = _glyph(CupertinoIcons.heart);

      // Act
      final icon = ThemeIcon.all(glyph);

      // Assert
      expect(icon.macos, glyph);
      expect(icon.windows, glyph);
      expect(icon.linux, glyph);
    });

    test('equals an icon of the same three glyphs, with the same hash', () {
      // Arrange
      final icon = ThemeIcon.all(_glyph(CupertinoIcons.heart));

      // Act
      final same = ThemeIcon.all(_glyph(CupertinoIcons.heart));

      // Assert
      expect(same, icon);
      expect(same.hashCode, icon.hashCode);
    });

    test('tells apart icons that differ on one system and names each system', () {
      // Arrange
      final icon = ThemeIcon.all(_glyph(CupertinoIcons.heart));

      // Act
      final other = ThemeIcon(
        macos: _glyph(CupertinoIcons.heart),
        windows: _glyph(CupertinoIcons.heart),
        linux: _glyph(CupertinoIcons.star),
      );

      // Assert
      expect(other, isNot(icon));
      expect(other.toString(), allOf(contains('macos:'), contains('windows:'), contains('linux:')));
    });
  });
}
