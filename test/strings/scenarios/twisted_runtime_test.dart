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

/// Names that Dart allows for a member although they look reserved, or
/// that the generated code uses elsewhere, each as a group and as an id.
const List<String> _names = [
  'get',
  'set',
  'reset',
  'language',
  'late',
  'required',
  'operator',
  'await',
  'yield',
  'dynamic',
  'values',
  'bool',
  'string',
  'best',
  'score',
  'locale',
  'context',
  'override',
  's',
  r'a$b',
];

/// Names refused as a group, since `S` has or reads them, but fine as an id.
const List<String> _idOnlyNames = [
  'of',
  'current',
  'languages',
  'delegate',
  'language_of',
  'int',
  'identical',
];

/// The columns of the CSV file: a plain language and two whose tags are a
/// keyword (`new`) and a core type (`int`).
const List<String> _tags = ['en', 'new', 'int'];

/// The keys of the CSV file, as `group.id` in the code.
final List<String> _keys = [
  for (final name in _names) '$name.$name',
  for (final name in [..._names, ..._idOnlyNames]) 'home.${_camel(name)}',
  'home.home',
  'home.control',
];

String _camel(String name) => name == 'language_of' ? 'languageOf' : name;

/// The text of [key] in each language: the second column has its own, the
/// third is empty and falls back to the first.
Map<String, String> _textsOf(String key) => {
  'en': key == 'home.control' ? 'a\u0007b\tc d' : 'en $key',
  'new': key == 'home.control' ? '' : 'new $key',
  'int': '',
};

String _csv() {
  final rows = [
    for (final name in _names) '$name;$name',
    for (final name in [..._names, ..._idOnlyNames]) 'home;$name',
    'home;home',
    'home;control',
  ];
  return 'group;id;${_tags.join(';')}\n'
      '${[for (var index = 0; index < rows.length; index++) '${rows[index]};${_tags.map((tag) => '"${_textsOf(_keys[index])[tag]}"').join(';')}'].join('\n')}\n';
}

/// The text each key shows in each language, after the fallback.
Map<String, Map<String, String>> _expected() => {
  for (final tag in _tags)
    tag: {
      for (final key in _keys)
        key: _textsOf(key)[tag]!.isEmpty
            ? _textsOf(key)['en']!
            : _textsOf(key)[tag]!,
    },
};

String _appTest() =>
    '''
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:scenario_app/gen/names.g.dart' as names;

final Map<String, dynamic> expected = jsonDecode(
  utf8.decode(base64.decode('${base64Encode(utf8.encode(jsonEncode(_expected())))}')),
);

void main() {
  test('every getter answers in each language, empty cells falling back', () {
    expect(names.Language.values.map((language) => language.name), [
      'en',
      'languageNew',
      'int',
    ]);
    for (final language in names.Language.values) {
      final inLanguage = names.S.languageOf(language);
      final actual = {
${[for (final key in _keys) "        r'$key': inLanguage.$key,"].join('\n')}
      };
      expect(actual, expected[language.tag], reason: language.tag);
    }
  });

  // Not async: await and yield are names of getters here. The delegate
  // loads synchronously.
  test('every static getter follows the language of the app', () {
    for (final language in names.Language.values) {
      names.S.delegate.load(language.locale);
      expect(names.S.current, language);
      final actual = {
${[for (final key in _keys) "        r'$key': names.S.$key,"].join('\n')}
      };
      expect(actual, expected[language.tag], reason: language.tag);
    }
  });
}
''';

void main() {
  test('names close to Dart keywords compile and give their texts', () async {
    // Arrange
    final files = {
      'lib/gen/names.g.dart': generatedOf(_csv()),
      'test/names_test.dart': _appTest(),
    };

    // Act
    final output = await runFlutterApp(files);

    // Assert
    expect(output, contains('All tests passed!'));
  });
}
