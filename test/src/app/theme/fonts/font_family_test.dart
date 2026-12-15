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

import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

const TextStyle _style = TextStyle(fontSize: 17, fontWeight: FontWeight.w600, height: 1.25, letterSpacing: 0.5);

final List<FontFamily> _googleFamilies = FontFamily.values.where((family) => family != FontFamily.system).toList();

/// Each family in [_style], with the loads of their files, which a test
/// cannot fetch, left to fail out of sight.
Future<Map<FontFamily, TextStyle>> _styledFamilies() async {
  final isFetching = GoogleFonts.config.allowRuntimeFetching;
  final print = debugPrint;
  GoogleFonts.config.allowRuntimeFetching = false;
  debugPrint = (message, {wrapWidth}) {};
  try {
    final styles = <FontFamily, TextStyle>{for (final family in _googleFamilies) family: family.styled(_style)};
    await GoogleFonts.pendingFonts().then<void>((_) {}, onError: (Object _) {});
    return styles;
  } finally {
    GoogleFonts.config.allowRuntimeFetching = isFetching;
    debugPrint = print;
  }
}

String _letters(String name) => name.replaceAll(' ', '').toLowerCase();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Map<FontFamily, TextStyle> styles;

  setUpAll(() async {
    styles = await _styledFamilies();
  });

  test('system keeps the style as it is, for the font of the system', () {
    // Act
    final styled = FontFamily.system.styled(_style);

    // Assert
    expect(styled, same(_style));
  });

  test('writes every family in the font of Google Fonts it is named after', () {
    // Act
    final fonts = styles.map((family, style) => MapEntry(family, style.fontFamilyFallback!.single));

    // Assert
    final misnamed = <String>[
      for (final MapEntry(key: family, value: font) in fonts.entries)
        if (_letters(font) != _letters(family.name)) '${family.name} -> $font',
    ];
    expect(misnamed, isEmpty);
  });

  test('gives each family a font of its own', () {
    // Act
    final fonts = <String>{for (final style in styles.values) style.fontFamilyFallback!.single};

    // Assert
    expect(fonts, hasLength(_googleFamilies.length));
  });

  test('keeps the size, the weight, the height and the spacing of the style in every family', () {
    // Act
    final changed = styles.entries.where(
      (entry) =>
          entry.value.fontSize != _style.fontSize ||
          entry.value.fontWeight != _style.fontWeight ||
          entry.value.height != _style.height ||
          entry.value.letterSpacing != _style.letterSpacing,
    );

    // Assert
    expect(changed.map((entry) => entry.key), isEmpty);
  });

  test('names the weight it asks Google Fonts for in the family of the style', () {
    // Act
    final styled = styles[FontFamily.playfairDisplay]!;

    // Assert
    expect(styled.fontFamily, 'PlayfairDisplay_600');
    expect(styled.fontFamilyFallback, <String>['PlayfairDisplay']);
  });
}
