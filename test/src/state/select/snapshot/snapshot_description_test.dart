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

import 'package:fiber_app/src/state/select/snapshot/snapshot.dart' show snapshotOf;
import 'package:fiber_app/src/state/select/snapshot/snapshot_description.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Unprintable {
  @override
  String toString() => throw StateError('no text');
}

String _describe(Object? value) => debugDescribeSnapshot(snapshotOf(value));

void main() {
  group('debugDescribeSnapshot', () {
    test('writes a map with its keys and values, and a map entry', () {
      // Act
      final map = _describe({'a': 1, 'b': true});
      final entry = _describe(const MapEntry('a', 1));

      // Assert
      expect(map, "{'a': 1, 'b': true}");
      expect(entry, "MapEntry('a': 1)");
    });

    test('writes an iterable that is neither a list nor a set in parentheses', () {
      // Act
      final description = _describe(Iterable<int>.generate(3));

      // Assert
      expect(description, '(0, 1, 2)');
    });

    test('shows the first 5 elements of a list or a map and counts the others', () {
      // Act
      final list = _describe([1, 2, 3, 4, 5, 6, 7]);
      final map = _describe({1: 1, 2: 2, 3: 3, 4: 4, 5: 5, 6: 6});

      // Assert
      expect(list, '[1, 2, 3, 4, 5, ... 2 more]');
      expect(map, '{1: 1, 2: 2, 3: 3, 4: 4, 5: 5, ... 1 more}');
    });

    test('hides what is nested deeper than 3 levels', () {
      // Act
      final map = _describe([
        [
          [
            {'a': 1},
          ],
        ],
      ]);
      final list = _describe([
        [
          [
            [1],
          ],
        ],
      ]);

      // Assert
      expect(map, '[[[{...}]]]');
      expect(list, '[[[[...]]]]');
    });

    test('cuts a description longer than 60 characters', () {
      // Act
      final description = _describe('x' * 100);

      // Assert
      expect(description, "'${'x' * 58}...");
    });

    test('names the type of a value whose toString throws', () {
      // Act
      final description = _describe(_Unprintable());

      // Assert
      expect(description, '<_Unprintable: toString() threw>');
    });
  });
}
