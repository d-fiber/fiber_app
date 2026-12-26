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

final class _Line {
  final String name;
  final int day;

  const _Line({required this.name, required this.day});
}

void main() {
  group('separatedBy', () {
    test('puts the separator between each two items', () {
      // Act
      final lists = [
        <String>[].separatedBy(','),
        ['a'].separatedBy(','),
        ['a', 'b', 'c'].separatedBy(','),
      ];

      // Assert
      expect(lists, [
        <String>[],
        ['a'],
        ['a', ',', 'b', ',', 'c'],
      ]);
    });

    test('separates widgets of a typed list', () {
      // Arrange
      const gap = RawGap(extent: 8);
      final tiles = [for (var index = 0; index < 3; index++) SizedBox(width: index.toDouble())];

      // Act
      final children = tiles.map<Widget>((tile) => tile).separatedBy(gap);

      // Assert
      expect(children, [tiles[0], gap, tiles[1], gap, tiles[2]]);
    });
  });

  group('distinctBy and groupedBy', () {
    test('distinctBy keeps the first item of each key, in order', () {
      // Arrange
      const lines = [_Line(name: 'a', day: 1), _Line(name: 'b', day: 2), _Line(name: 'c', day: 1)];

      // Act
      final firsts = lines.distinctBy((line) => line.day).map((line) => line.name);

      // Assert
      expect(firsts, ['a', 'b']);
    });

    test('groupedBy keeps the keys in the order they appear', () {
      // Arrange
      const lines = [_Line(name: 'a', day: 2), _Line(name: 'b', day: 1), _Line(name: 'c', day: 2)];

      // Act
      final groups = lines.groupedBy((line) => line.day);

      // Assert
      expect(groups.keys, [2, 1]);
      expect(groups[2]!.map((line) => line.name), ['a', 'c']);
    });
  });

  group('chunked', () {
    test('cuts in lists of the size, the last one shorter', () {
      // Act
      final chunks = [1, 2, 3, 4, 5, 6, 7].chunked(3);

      // Assert
      expect(chunks, [
        [1, 2, 3],
        [4, 5, 6],
        [7],
      ]);
    });

    test('gives no list for no item', () {
      // Act
      final chunks = <int>[].chunked(2);

      // Assert
      expect(chunks, isEmpty);
    });

    test('throws an InvalidChunkSizeError below 1', () {
      // Act
      List<List<int>> chunks() => [1].chunked(0);

      // Assert
      expect(chunks, throwsA(isA<InvalidChunkSizeError>()));
    });
  });

  group('sumBy', () {
    test('keeps whole numbers whole and decimal ones decimal', () {
      // Arrange
      const lines = [_Line(name: 'a', day: 1), _Line(name: 'b', day: 2)];

      // Act
      final days = lines.sumBy((line) => line.day);
      final halves = lines.sumBy((line) => line.day / 2);

      // Assert
      expect(days, isA<int>());
      expect(days, 3);
      expect(halves, 1.5);
    });

    test('gives a zero of the type of the values for no item', () {
      // Arrange
      const lines = <_Line>[];

      // Act
      final days = lines.sumBy((line) => line.day);
      final halves = lines.sumBy((line) => line.day / 2);

      // Assert
      expect(days, 0);
      expect(halves, 0.0);
      expect(halves, isA<double>());
    });
  });

  group('copies of a list', () {
    test('updatedWhere changes the accepted items only', () {
      // Arrange
      final numbers = [1, 2, 3, 4];

      // Act
      final updated = numbers.updatedWhere(test: (number) => number.isEven, change: (number) => number * 10);

      // Assert
      expect(updated, [1, 20, 3, 40]);
      expect(numbers, [1, 2, 3, 4]);
    });

    test('toggled removes every copy of a held item and adds a missing one', () {
      // Arrange
      final tags = ['a', 'b', 'a'];

      // Act
      final without = tags.toggled('a');
      final withNew = tags.toggled('c');

      // Assert
      expect(without, ['b']);
      expect(withNew, ['a', 'b', 'a', 'c']);
      expect(tags, ['a', 'b', 'a']);
    });

    test('sortedBy sorts by the key and keeps the order of equal keys', () {
      // Arrange
      const lines = [_Line(name: 'a', day: 2), _Line(name: 'b', day: 1), _Line(name: 'c', day: 2)];
      var calls = 0;

      // Act
      final sorted = lines.sortedBy((line) {
        calls++;
        return line.day;
      });

      // Assert
      expect(sorted.map((line) => line.name), ['b', 'a', 'c']);
      expect(calls, 3);
    });

    test('sortedByDescending sorts largest first and keeps the order of equal keys', () {
      // Arrange
      const lines = [_Line(name: 'a', day: 2), _Line(name: 'b', day: 1), _Line(name: 'c', day: 2)];

      // Act
      final sorted = lines.sortedByDescending((line) => line.day);

      // Assert
      expect(sorted.map((line) => line.name), ['a', 'c', 'b']);
    });

    test('sortedBy sorts by a text or a date', () {
      // Arrange
      final dates = [DateTime(2026, 3), DateTime(2026), DateTime(2026, 2)];

      // Act
      final byDate = dates.sortedBy((date) => date);
      final byName = ['b', 'c', 'a'].sortedBy((name) => name);

      // Assert
      expect(byDate, [DateTime(2026), DateTime(2026, 2), DateTime(2026, 3)]);
      expect(byName, ['a', 'b', 'c']);
    });
  });
}
