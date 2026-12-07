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

List<String> _keysOf(StringTable table) => [
  for (final group in table.groups)
    for (final string in group.strings) '${group.name}.${string.id}',
];

void main() {
  test('an id twice in a group is refused with both rows', () {
    // Arrange
    const csv =
        'group;id;en\n'
        'common;next;Next\n'
        'common;cancel;Cancel\n'
        'common;next;Next again\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<DuplicateId>(['Line 4', 'line 2', '"next"'])),
    );
  });

  test('the same id in two groups is two strings', () {
    // Arrange
    const csv = 'group;id;en\ncommon;next;Next\nauth;next;Continue\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_keysOf(table), ['common.next', 'auth.next']);
  });

  for (final keyword in ['class', 'for', 'new', 'null', 'is', 'switch']) {
    test('the Dart keyword "$keyword" is refused as an id', () {
      // Arrange
      final csv = 'group;id;en\ncommon;$keyword;Text\n';

      // Act
      StringTable parse() => StringTable.parse(csv);

      // Assert
      expect(
        parse,
        throwsA(isRefusal<InvalidKeyName>(['Line 2', '"$keyword"'])),
      );
    });
  }

  test('a Dart keyword is refused as a group', () {
    // Arrange
    const csv = 'group;id;en\nclass;title;Text\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<InvalidKeyName>(['Line 2', 'group', '"class"'])),
    );
  });

  test('a name starting with a digit is refused', () {
    // Arrange
    const csv = 'group;id;en\ncommon;1st_place;First\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<InvalidKeyName>(['Line 2', '"1st_place"'])),
    );
  });

  test('a name with accents or other scripts is refused', () {
    // Arrange
    const csv = 'group;id;fr\ncommon;café;Café\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<InvalidKeyName>(['Line 2', '"café"', 'letters'])),
    );
  });

  test('dashes and spaces in names become lowerCamelCase', () {
    // Arrange
    const csv =
        'group;id;en\n'
        'sign-in page;forgot password;Forgot?\n'
        'sign-in page;email-hint;Email\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_keysOf(table), [
      'signInPage.forgotPassword',
      'signInPage.emailHint',
    ]);
  });

  test('two ids equal after lowerCamelCase are refused, naming both', () {
    // Arrange
    const csv =
        'group;id;en\n'
        'auth;sign_in;Sign in\n'
        'auth;sign-in;Sign in again\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(
        isRefusal<DuplicateId>(['Line 3', '"sign-in"', 'signIn', 'line 2']),
      ),
    );
  });

  test('two groups equal after lowerCamelCase are one group', () {
    // Arrange
    const csv =
        'group;id;en\n'
        'sign_in;title;Sign in\n'
        'signIn;hint;Your email\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_keysOf(table), ['signIn.title', 'signIn.hint']);
  });

  for (final reserved in [
    'current',
    'languages',
    'delegate',
    'of',
    'language_of',
    'hashCode',
    'toString',
    'runtimeType',
  ]) {
    test('the group "$reserved", already a member of S, is refused', () {
      // Arrange
      final csv = 'group;id;en\n$reserved;title;Text\n';

      // Act
      StringTable parse() => StringTable.parse(csv);

      // Assert
      expect(
        parse,
        throwsA(isRefusal<StringTableException>(['Line 2', '"$reserved"'])),
      );
    });
  }

  test('an id named like a member of S is fine inside its group', () {
    // Arrange
    const csv = 'group;id;en\nsettings;language;Language\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, contains("String get language => 'Language';"));
  });

  test('an id made of separators only cannot name a member', () {
    // Arrange
    const csv = 'group;id;en\ncommon;__;Text\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<InvalidKeyName>(['Line 2', '"__"', 'cannot name'])),
    );
  });

  test('very long names are kept', () {
    // Arrange
    final id = 'word_' * 60;
    final csv = 'group;id;en\ncommon;${id}end;Text\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(table.groups.single.strings.single.id, startsWith('wordWord'));
    expect(table.groups.single.strings.single.id.length, 243);
  });
}
