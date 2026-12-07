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

List<String> _keysOf(String csv) => [
  for (final group in StringTable.parse(csv).groups)
    for (final string in group.strings) '${group.name}.${string.id}',
];

void main() {
  test('a group and an id of the same name give S.home.home', () {
    // Arrange
    const csv = 'group;id;en\nhome;home;Home\nhome;title;Title\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(_keysOf(csv), ['home.home', 'home.title']);
    expect(generated, contains('static const _Home home = _Home._();'));
    expect(generated, contains("String get home => 'Home';"));
  });

  test('a group and an id swapped are two strings', () {
    // Arrange
    const csv = 'group;id;en\na;b;AB\nb;a;BA\na;a;AA\nb;b;BB\n';

    // Act
    final keys = _keysOf(csv);

    // Assert
    expect(keys, ['a.b', 'a.a', 'b.a', 'b.b']);
  });

  test('the same id in ten groups is ten getters', () {
    // Arrange
    final csv =
        'group;id;en\n'
        '${[for (var level = 0; level < 10; level++) 'level$level;title;T$level'].join('\n')}\n';

    // Act
    final keys = _keysOf(csv);

    // Assert
    expect(keys, [
      for (var level = 0; level < 10; level++) 'level$level.title',
    ]);
  });

  test('the rows of a group spread over the file keep the file order', () {
    // Arrange
    const csv = 'group;id;en\nb;x;1\na;x;2\nb;y;3\na;y;4\n';

    // Act
    final keys = _keysOf(csv);

    // Assert
    expect(keys, ['b.x', 'b.y', 'a.x', 'a.y']);
  });

  test('home.title and the group home_title with its id short are apart', () {
    // Arrange
    const csv = 'group;id;en\nhome;title;Title\nhome_title;short;Short\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(_keysOf(csv), ['home.title', 'homeTitle.short']);
    expect(generated, contains('static const _HomeTitle homeTitle'));
  });

  for (final dotted in ['home.title', 'a.b.a.b.x', 'home.home.title']) {
    test('the dotted key "$dotted" is refused: keys do not nest', () {
      // Arrange
      final csv = 'group;id;en\nhome;$dotted;Text\n';

      // Act
      StringTable parse() => StringTable.parse(csv);

      // Assert
      expect(
        parse,
        throwsA(isRefusal<InvalidKeyName>(['Line 2', 'id', '"$dotted"'])),
      );
    });
  }

  test('a dotted group is refused with its line', () {
    // Arrange
    const csv = 'group;id;en\ncommon;next;Next\nhome.sub;title;Title\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<InvalidKeyName>(['Line 3', 'group', '"home.sub"'])),
    );
  });

  for (final spelling in [
    'homeTitle',
    'home-title',
    'Home Title',
    'HOME_TITLE',
  ]) {
    test('"$spelling" after home_title is the same getter, refused', () {
      // Arrange
      final csv = 'group;id;en\nhome;home_title;A\nhome;$spelling;B\n';

      // Act
      StringTable parse() => StringTable.parse(csv);

      // Assert
      expect(
        parse,
        throwsA(
          isRefusal<DuplicateId>([
            'Line 3',
            '"$spelling"',
            'S.home.homeTitle',
            'line 2',
          ]),
        ),
      );
    });
  }

  test('two ids differing in case only are refused', () {
    // Arrange
    const csv = 'group;id;en\nhome;Title;A\nhome;title;B\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<DuplicateId>(['Line 3', '"title"', 'line 2'])),
    );
  });

  test('an exact duplicate key is refused, naming both lines', () {
    // Arrange
    const csv = 'group;id;en\nhome;title;A\ncommon;next;N\nhome;title;A\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<DuplicateId>(['Line 4', 'line 2', 'S.home.title'])),
    );
  });

  for (final name in ['👍', '!!!', '-', 'é', 'ho;me']) {
    test('the id "$name" cannot name a getter and is refused', () {
      // Arrange
      final csv = 'group;id;en\nhome;"$name";Text\n';

      // Act
      StringTable parse() => StringTable.parse(csv);

      // Assert
      expect(
        parse,
        throwsA(isRefusal<StringTableException>(['Line 2', '"$name"'])),
      );
    });
  }

  for (final name in ['int', 'identical']) {
    test('the group "$name", which the code of S reads, is refused', () {
      // Arrange
      final csv = 'group;id;en\ncommon;next;Next\n$name;title;Title\n';

      // Act
      StringTable parse() => StringTable.parse(csv);

      // Assert
      expect(
        parse,
        throwsA(
          isRefusal<GroupTakenByS>([
            'Line 3',
            '"$name" would be S.$name',
            'hide the name $name',
            'rename the group',
          ]),
        ),
      );
    });
  }

  test('int and identical are fine as ids', () {
    // Arrange
    const csv = 'group;id;en\nnumbers;int;Integer\nnumbers;identical;Same\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, contains("String get int => 'Integer';"));
    expect(generated, contains("String get identical => 'Same';"));
  });

  test('S and Language as names become the members s and language', () {
    // Arrange
    const csv = 'group;id;en\nhome;S;Es\nhome;Language;Lang\nS;title;T\n';

    // Act
    final keys = _keysOf(csv);

    // Assert
    expect(keys, ['home.s', 'home.language', 's.title']);
  });

  test('a line break inside a quoted id separates its words', () {
    // Arrange
    const csv = 'group;id;en\nhome;"next\nstep";Next\n';

    // Act
    final keys = _keysOf(csv);

    // Assert
    expect(keys, ['home.nextStep']);
  });

  test('an acronym is one word: HTTPServer and http_server differ', () {
    // Arrange
    const csv = 'group;id;en\nnet;HTTPServer;A\nnet;http_server;B\n';

    // Act
    final keys = _keysOf(csv);

    // Assert
    expect(keys, ['net.httpserver', 'net.httpServer']);
  });
}
