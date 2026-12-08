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

import 'package:fiber_app/src/values/kit_common/language/locale_tag.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads every spelling a device or a settings screen uses', () {
    // Arrange
    const spellings = [
      'pt-BR',
      'pt_BR',
      'PT_br',
      ' pt-BR ',
      'pt_BR.UTF-8',
      'pt-BR-u-ca-gregory',
    ];

    // Act
    final names = [
      for (final spelling in spellings) LocaleTag.parse(spelling).name,
    ];

    // Assert
    expect(names, everyElement('pt_BR'));
  });

  test('keeps the script in title case before the region', () {
    // Arrange
    const text = 'zh-hant-hk';

    // Act
    final tag = LocaleTag.parse(text);

    // Assert
    expect(tag.language, 'zh');
    expect(tag.script, 'Hant');
    expect(tag.region, 'HK');
    expect(tag.country, 'HK');
  });

  test('tells an area apart from a country', () {
    // Arrange
    const text = 'es-419';

    // Act
    final tag = LocaleTag.parse(text);

    // Assert
    expect(tag.region, '419');
    expect(tag.country, isNull);
    expect(tag.hasArea, isTrue);
  });

  test('reads a text without a language as undetermined', () {
    // Arrange
    const texts = ['', '  ', 'C', '1'];

    // Act
    final names = [for (final text in texts) LocaleTag.parse(text).name];

    // Assert
    expect(names, everyElement('und'));
  });

  test('resolves to the closest locale a data set knows, else English', () {
    // Arrange
    final tag = LocaleTag.parse('zh-Hant-HK');

    // Act
    final regional = tag.resolve(['zh', 'zh_HK'].contains);
    final traditional = tag.resolve(['zh', 'zh_TW'].contains);
    final english = tag.resolve(['fr'].contains);

    // Assert
    expect(regional, 'zh_HK');
    expect(traditional, 'zh_TW');
    expect(english, 'en');
  });
}
