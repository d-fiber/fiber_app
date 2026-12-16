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

import 'package:fiber_app/src/state/select/snapshot/snapshot.dart' show changedSnapshot, snapshotOf;
import 'package:fiber_app/src/state/select/snapshot/snapshot_diff.dart' show debugSnapshotDiff;
import 'package:flutter_test/flutter_test.dart';

final class _BoxWithoutEquality {
  final int value;

  _BoxWithoutEquality(this.value);

  @override
  String toString() => 'Box($value)';
}

List<String> _diff({required Object? a, required Object? b}) =>
    debugSnapshotDiff(before: snapshotOf(a), after: snapshotOf(b)).changes;

void main() {
  group('debugSnapshotDiff', () {
    test('lists: a change is located by its index', () {
      // Act
      final changedItem = _diff(a: [false, false], b: [false, true]);
      final addedItem = _diff(a: [1, 2], b: [1, 2, 3]);
      final removedItem = _diff(a: [1, 2], b: [1]);

      // Assert
      expect(changedItem, ['select[1] false → true']);
      expect(addedItem, ['select.length 2 → 3', 'select[2] added: 3']);
      expect(removedItem, ['select.length 2 → 1', 'select[1] removed (was 2)']);
    });

    test('nested maps and strings: a change is located by its key, and a key '
        'order change is listed', () {
      // Act
      final nested = _diff(
        a: {
          'a': [1],
          'b': 'x',
        },
        b: {
          'a': [2],
          'c': 'y',
        },
      );
      final reordered = _diff(a: {'a': 1, 'b': 2}, b: {'b': 2, 'a': 1});

      // Assert
      expect(nested, ["select['a'][0] 1 → 2", "select['c'] added: 'y'", "select['b'] removed (was 'x')"]);
      expect(reordered, ["select key order changed: 'a', 'b' → 'b', 'a'"]);
    });

    test('leaves, sets, a change of kind and records are described', () {
      // Act
      final string = _diff(a: 'a', b: 'b');
      final number = _diff(a: 1, b: 1.0);
      final set = _diff(a: {1, 2}, b: {1, 3});
      final kind = _diff(a: [1], b: {1});
      final record = debugSnapshotDiff(before: snapshotOf(1), after: changedSnapshot);

      // Assert
      expect(string, ["select 'a' → 'b'"]);
      expect(number, ['select 1 → 1.0']);
      expect(set, ['select added: 3', 'select removed: 2']);
      expect(kind, ['select [1] → {1}']);
      expect(record.isRecording, isTrue);
      expect(record.changes.single, contains('record'));
    });

    test('two values with the same text but not == are flagged as same '
        'text', () {
      // Act
      final result = debugSnapshotDiff(
        before: snapshotOf(_BoxWithoutEquality(1)),
        after: snapshotOf(_BoxWithoutEquality(1)),
      );

      // Assert
      expect(result.isSameText, isTrue);
      expect(result.changes, ['select Box(1) → Box(1) (same text, not ==)']);
      expect(
        debugSnapshotDiff(
          before: snapshotOf([_BoxWithoutEquality(1), 2]),
          after: snapshotOf([_BoxWithoutEquality(1), 3]),
        ).isSameText,
        isFalse,
      );
    });

    test('the list of changes is truncated, the total is kept', () {
      // Act
      final result = debugSnapshotDiff(before: snapshotOf(List.filled(20, 0)), after: snapshotOf(List.filled(20, 1)));

      // Assert
      expect(result.total, 20);
      expect(result.changes, hasLength(6));
    });

    test('a map entry: a change is located in its key or its value', () {
      // Act
      final value = _diff(a: const MapEntry('a', 1), b: const MapEntry('a', 2));
      final key = _diff(a: const MapEntry('a', 1), b: const MapEntry('b', 1));
      final same = _diff(a: const MapEntry('a', 1), b: const MapEntry('a', 1));

      // Assert
      expect(value, ['select.value 1 → 2']);
      expect(key, ["select.key 'a' → 'b'"]);
      expect(same, isEmpty);
    });

    test('a value after a record is described with no previous value', () {
      // Act
      final result = debugSnapshotDiff(before: changedSnapshot, after: snapshotOf([1]));

      // Assert
      expect(result.changes, ['select (no previous value) → [1]']);
      expect(result.isRecording, isFalse);
    });

    test('sets: a change of order, or elements with the same text but not ==, are described', () {
      // Act
      final reordered = _diff(a: {1, 2}, b: {2, 1});
      final sameText = debugSnapshotDiff(
        before: snapshotOf({_BoxWithoutEquality(1)}),
        after: snapshotOf({_BoxWithoutEquality(1)}),
      );

      // Assert
      expect(reordered, ['select order changed: {1, 2} → {2, 1}']);
      expect(sameText.changes, ['select {Box(1)} → {Box(1)} (same text, not ==)']);
      expect(sameText.isSameText, isTrue);
    });

    test('is empty when nothing changed', () {
      // Act
      final unchanged = debugSnapshotDiff(before: snapshotOf([1, 'a']), after: snapshotOf([1, 'a']));
      final changed = debugSnapshotDiff(before: snapshotOf([1]), after: snapshotOf([2]));

      // Assert
      expect(unchanged.isEmpty, isTrue);
      expect(changed.isEmpty, isFalse);
    });
  });
}
