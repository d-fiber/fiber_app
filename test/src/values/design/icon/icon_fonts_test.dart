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

import 'package:fiber_app/src/theme/families/desktop/family_icons.g.dart' as desktop;
import 'package:fiber_app/src/theme/families/mobile/family_icons.g.dart' as mobile;
import 'package:fiber_app/src/theme/families/web/family_icons.g.dart' as web;
import 'package:fiber_app/src/values/design/icon/icon_fonts.dart';
import 'package:flutter/foundation.dart' show LicenseRegistry;
import 'package:flutter/widgets.dart' show IconData;
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('IconFonts', () {
    test('keeps a glyph of every font the catalogs draw from', () {
      // Arrange
      final drawn = <IconData>[
        for (final icon in mobile.FamilyIcons.values) ...<IconData>[icon.android.data, icon.ios.data],
        for (final icon in desktop.FamilyIcons.values) ...<IconData>[
          icon.macos.data,
          icon.windows.data,
          icon.linux.data,
        ],
        for (final glyph in web.FamilyIcons.values) glyph.data,
      ];

      // Act
      final kept = IconFonts.kept.map((glyph) => '${glyph.fontPackage}/${glyph.fontFamily}').toSet();

      // Assert
      final families = drawn.map((glyph) => '${glyph.fontPackage}/${glyph.fontFamily}').toSet();
      expect(kept.containsAll(families), isTrue, reason: '${families.difference(kept)}');
    });

    test('keeps the two other styles of Material Symbols, which its package ships too', () {
      // Arrange
      const kept = IconFonts.kept;

      // Act
      final families = kept.map((glyph) => glyph.fontFamily).toList();

      // Assert
      expect(families, containsAll(<String>['MaterialSymbolsRounded', 'MaterialSymbolsSharp']));
    });

    testWidgets('adds the licences of the Yaru and the Lucide icons, once', (tester) async {
      // Arrange
      final before = await tester.runAsync(() => LicenseRegistry.licenses.toList());

      // Act
      IconFonts.registerLicenses();
      IconFonts.registerLicenses();
      final after = await tester.runAsync(() => LicenseRegistry.licenses.toList());

      // Assert
      final added = after!.skip(before!.length).toList();
      expect(added.map((entry) => entry.packages.single), <String>['Yaru icons', 'Lucide icons']);
      final yaru = added.first.paragraphs.map((paragraph) => paragraph.text).join('\n');
      expect(yaru, startsWith('The Yaru icons, drawn by the Ubuntu Yaru team'));
      expect(yaru.length, greaterThan(200));
    });
  });
}
