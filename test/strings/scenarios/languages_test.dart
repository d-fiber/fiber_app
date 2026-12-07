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

import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/refusals.dart';
import 'support/generated_code.dart';

void main() {
  test('one language generates getters without a switch', () {
    // Arrange
    const csv = 'group;id;en\ncommon;next;Next\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, containsCode("String get next => 'Next';"));
    expect(
      generated,
      containsCode("en(tag: 'en', locale: Locale.fromSubtags("),
    );
  });

  test('20 languages give 20 values in the order of the columns', () {
    // Arrange
    const tags = [
      'en', 'fr', 'de', 'es', 'it', 'pt', 'nl', 'sv', 'da', 'fi', //
      'no', 'pl', 'cs', 'tr', 'el', 'ru', 'uk', 'ar', 'he', 'ja',
    ];
    final csv =
        'group;id;${tags.join(';')}\n'
        'common;next;${tags.map((tag) => 'next $tag').join(';')}\n';

    // Act
    final table = StringTable.parse(csv);
    final generated = generatedOf(csv);

    // Assert
    expect(table.languages, tags);
    for (final tag in tags.skip(1)) {
      expect(generated, containsCode("Language.$tag => 'next $tag'"));
    }
    expect(generated, containsCode("_ => 'next en'"));
  });

  test('region and script tags keep their BCP 47 form and locale', () {
    // Arrange
    const csv =
        'group;id;pt-BR;zh-Hant-TW;es-419;zh_hans\n'
        'common;next;Próximo;下一個;Siguiente;下一个\n';

    // Act
    final table = StringTable.parse(csv);
    final generated = generatedOf(csv);

    // Assert
    expect(table.languages, ['pt-BR', 'zh-Hant-TW', 'es-419', 'zh-Hans']);
    expect(
      [for (final language in table.languages) language.memberName],
      ['ptBr', 'zhHantTw', 'es419', 'zhHans'],
    );
    expect(
      generated,
      containsCode(
        "Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', "
        "countryCode: 'TW')",
      ),
    );
    expect(
      generated,
      containsCode(
        "Locale.fromSubtags(languageCode: 'es', countryCode: '419')",
      ),
    );
  });

  test('uppercase and underscore spellings are normalized', () {
    // Arrange
    const csv = 'group;id;EN;PT_br;ZH-HANT\ncommon;next;a;b;c\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(table.languages, ['en', 'pt-BR', 'zh-Hant']);
  });

  test('two spellings of the same language are refused', () {
    // Arrange
    const csv = 'group;id;pt-BR;pt_br\ncommon;next;a;b\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<RepeatedLanguage>(['Line 1', '"pt_br"', 'twice'])),
    );
  });

  for (final invalid in ['english', 'fr fr', '1a', 'e', 'en-', 'en-USA-x']) {
    test('the language column "$invalid" is refused as not a BCP 47 tag', () {
      // Arrange
      final csv = 'group;id;$invalid\ncommon;next;Next\n';

      // Act
      StringTable parse() => StringTable.parse(csv);

      // Assert
      expect(
        parse,
        throwsA(
          isRefusal<UnsupportedLanguageColumn>(['Line 1', invalid, 'BCP 47']),
        ),
      );
    });
  }

  test('a variant subtag is refused: a Locale cannot hold it', () {
    // Arrange
    const csv = 'group;id;sl-rozaj\ncommon;next;Naprej\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(
        isRefusal<UnsupportedLanguageColumn>(['Line 1', 'sl-rozaj', 'BCP 47']),
      ),
    );
  });

  test('a tag that names a member of the enum gets language in front', () {
    // Arrange
    const csv = 'group;id;tag;is;in\ncommon;next;a;b;c\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(
      [for (final language in table.languages) language.memberName],
      ['languageTag', 'languageIs', 'languageIn'],
    );
  });

  test('a fully empty language column falls back to the row', () {
    // Arrange
    const csv =
        'group;id;en;fr;de\n'
        'common;next;Next;;Weiter\n'
        'common;cancel;Cancel;;\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, isNot(containsCode('Language.fr =>')));
    expect(generated, containsCode("Language.de => 'Weiter', _ => 'Next'"));
    expect(generated, containsCode("String get cancel => 'Cancel';"));
  });

  test('an empty first column falls back to the first translated text', () {
    // Arrange
    const csv = 'group;id;en;fr;de\ncommon;next;;Suivant;\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, containsCode("String get next => 'Suivant';"));
  });

  test('the supported locales list every language, first column first', () {
    // Arrange
    const csv = 'group;id;fr;en-GB\ncommon;next;Suivant;Next\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(
      generated,
      containsCode(
        "const [Locale.fromSubtags(languageCode: 'fr'), "
        "Locale.fromSubtags(languageCode: 'en', countryCode: 'GB')]",
      ),
    );
  });
}
