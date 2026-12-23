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
import 'package:flutter_test/flutter_test.dart';

const Font _body = Font(size: 17, weight: FontWeight.w400, height: 22 / 17, letterSpacing: -0.43);

Font _inFamily(ThemeFontFamily family) => Font(
  size: _body.size,
  weight: _body.weight,
  height: _body.height,
  letterSpacing: _body.letterSpacing,
  family: family,
);

void main() {
  test('equals a font of the same values, with the same hash', () {
    // Arrange
    final font = _inFamily(FontFamily.lora);

    // Act
    final same = _inFamily(FontFamily.lora);

    // Assert
    expect(same, font);
    expect(same.hashCode, font.hashCode);
  });

  test('tells apart a font of another family or another weight', () {
    // Arrange
    final font = _inFamily(FontFamily.lora);

    // Act
    final otherFamily = _inFamily(FontFamily.inter);
    final otherWeight = font.strong;

    // Assert
    expect(otherFamily, isNot(font));
    expect(otherWeight, isNot(font));
  });

  test('names each of its values in its description', () {
    // Arrange
    final font = _inFamily(FontFamily.system);

    // Act
    final description = font.toString();

    // Assert
    expect(
      description,
      allOf(
        contains('size: 17'),
        contains('weight:'),
        contains('height:'),
        contains('letterSpacing: -0.43'),
        contains('family: FontFamily.system'),
      ),
    );
  });

  test('gives its values and its own family in its style', () {
    // Arrange
    const font = Font(
      size: 17,
      weight: FontWeight.w600,
      height: 22 / 17,
      letterSpacing: -0.43,
      family: GenAssetFont('Lora'),
    );

    // Act
    final style = font.style;

    // Assert
    expect(style.fontSize, 17);
    expect(style.fontWeight, FontWeight.w600);
    expect(style.height, 22 / 17);
    expect(style.letterSpacing, -0.43);
    expect(style.fontFamily, 'Lora');
  });
}
