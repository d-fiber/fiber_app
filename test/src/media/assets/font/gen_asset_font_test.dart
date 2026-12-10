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
import 'package:fiber_app/src/app/theme/web/standard_fonts.dart';
import 'package:fiber_app/theme/web.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Fonts extends StandardFonts {
  const _Fonts();

  @override
  ThemeFontFamily get family => const GenAssetFont('Poppins');
}

void main() {
  test('gives a text style in its family', () {
    // Arrange
    const font = GenAssetFont('Poppins');

    // Act
    final style = font.style(fontSize: 18, fontWeight: FontWeight.w600);

    // Assert
    expect(style, const TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.w600));
  });

  test('two fonts of the same family are equal', () {
    // Arrange
    const first = GenAssetFont('Poppins');
    const second = GenAssetFont('Poppins');

    // Act
    final isEqual = first == second;

    // Assert
    expect(isEqual, isTrue);
    expect(first, isNot(const GenAssetFont('Inter')));
  });

  test('is the font family of a theme', () {
    // Arrange
    const fonts = _Fonts();

    // Act
    final body = fonts.body1;

    // Assert
    expect(body.fontFamily, 'Poppins');
    expect(body.fontSize, 16);
  });
}
