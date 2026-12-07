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

@Timeout(Duration(minutes: 5))
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'support/flutter_app.dart';
import 'support/generated_code.dart';
import 'support/tricky_texts.dart';

/// Seven languages, with scripts and regions, and an empty German column.
const String _worldCsv =
    'group;id;fr;zh-Hans;zh-Hant;pt-BR;pt;es-419;de\n'
    'common;next;Suivant;下一个;下一個;Próximo;Seguinte;Siguiente;\n';

/// Two languages the phone of `flutter test` (en-US, zh-CN) has not.
const String _europeCsv = 'group;id;fr;de\ncommon;next;Suivant;Weiter\n';

/// The widget test run inside the generated app.
String _appTest() =>
    '''
import 'dart:convert';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scenario_app/gen/content.g.dart' as content;
import 'package:scenario_app/gen/europe.g.dart' as europe;
import 'package:scenario_app/gen/world.g.dart' as world;

final Map<String, dynamic> expected = jsonDecode(
  utf8.decode(base64.decode('${base64Encode(utf8.encode(jsonEncode(trickyTexts)))}')),
);

void main() {
  test('every tricky text compiles and reads back as written', () {
    final actual = {
${[for (final id in trickyTexts.keys) "      '$id': content.S.content.$id,"].join('\n')}
    };
    expect(actual, expected);
  });

  test('a phone in languages the CSV lacks gets the first column', () {
    expect(PlatformDispatcher.instance.locales, const [
      Locale('en', 'US'),
      Locale('zh', 'CN'),
    ]);
    expect(europe.S.current, europe.Language.fr);
    expect(europe.S.common.next, 'Suivant');
  });

  test('the first phone language the CSV has is used', () {
    expect(world.S.current, world.Language.zhHans);
    expect(world.S.common.next, '下一个');
  });

  test('languageOf gives each language, whatever S.current is', () {
    const texts = {
      world.Language.fr: 'Suivant',
      world.Language.zhHans: '下一个',
      world.Language.zhHant: '下一個',
      world.Language.ptBr: 'Próximo',
      world.Language.pt: 'Seguinte',
      world.Language.es419: 'Siguiente',
      world.Language.de: 'Suivant',
    };
    for (final MapEntry(key: language, value: text) in texts.entries) {
      expect(world.S.languageOf(language).common.next, text, reason: language.tag);
    }
    expect(world.S.current, world.Language.zhHans);
    expect(world.S.common.next, '下一个');
  });

  test('the supported locales list the columns in order', () {
    expect(
      world.S.delegate.supportedLocales.map((locale) => locale.toLanguageTag()),
      ['fr', 'zh-Hans', 'zh-Hant', 'pt-BR', 'pt', 'es-419', 'de'],
    );
  });

  test('a locale finds the closest language by script then region', () async {
    const cases = {
      'zh-Hant-TW': world.Language.zhHant,
      'zh-Hans-CN': world.Language.zhHans,
      'zh-Hant': world.Language.zhHant,
      'pt-BR': world.Language.ptBr,
      'pt-PT': world.Language.pt,
      'pt': world.Language.pt,
      'es-MX': world.Language.es419,
      'fr-CA': world.Language.fr,
      'de-AT': world.Language.de,
    };
    for (final MapEntry(key: tag, value: language) in cases.entries) {
      final parts = tag.split('-');
      final locale = Locale.fromSubtags(
        languageCode: parts.first,
        scriptCode: parts.skip(1).where((part) => part.length == 4).firstOrNull,
        countryCode: parts.skip(1).where((part) => part.length != 4).firstOrNull,
      );
      await world.S.delegate.load(locale);
      expect(world.S.current, language, reason: tag);
    }
    expect(world.S.delegate.isSupported(const Locale('ja')), isFalse);
  });

  testWidgets('the locale of the app picks the language of S.of', (
    tester,
  ) async {
    Widget app(Locale locale) => Localizations(
      locale: locale,
      delegates: const [world.S.delegate, DefaultWidgetsLocalizations.delegate],
      child: Builder(
        builder: (context) {
          world.S.of(context);
          return Text(world.S.common.next, textDirection: TextDirection.ltr);
        },
      ),
    );
    await tester.pumpWidget(app(const Locale('pt', 'BR')));
    expect(find.text('Próximo'), findsOneWidget);
    await tester.pumpWidget(
      app(const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'TW')),
    );
    await tester.pump();
    expect(find.text('下一個'), findsOneWidget);
    expect(world.S.current, world.Language.zhHant);
    expect(world.S.languageOf(world.Language.es419).common.next, 'Siguiente');
  });
}
''';

void main() {
  test(
    'the generated code compiles and resolves languages at run time',
    () async {
      // Arrange
      final files = {
        'lib/gen/content.g.dart': generatedOf(trickyCsv()),
        'lib/gen/world.g.dart': generatedOf(_worldCsv),
        'lib/gen/europe.g.dart': generatedOf(_europeCsv),
        'test/strings_test.dart': _appTest(),
      };

      // Act
      final output = await runFlutterApp(files);

      // Assert
      expect(output, contains('All tests passed!'));
    },
  );
}
