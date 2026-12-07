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

import 'package:fiber_app/src/provider/select/snapshot/snapshot.dart';
import 'package:fiber_app/src/provider/select/snapshot/snapshot_description.dart';
import 'package:flutter/foundation.dart';

/// The differences between two selected values, used by the debug tooling
/// to explain why a `ProviderBuilder` rebuilt, see [debugSnapshotDiff].
final class DebugSnapshotDiff {
  /// The changes found, at most the `maxChanges` given to
  /// [debugSnapshotDiff], in the order they were found.
  ///
  /// Each one names the path of the change from the root, for example
  /// `select[1] false → true` or `select.length 2 → 3`.
  final List<String> changes;

  /// The number of changes found; [changes] may hold fewer.
  final int total;

  /// Whether every change prints the same before and after (`Foo → Foo`):
  /// the value is likely an object without `==`, or a new instance each
  /// time.
  final bool sameText;

  /// Whether a record was selected: it never compares the same, see
  /// [snapshotOf].
  final bool record;

  const DebugSnapshotDiff._({
    required this.changes,
    required this.total,
    required this.sameText,
    required this.record,
  });

  /// Whether no change was found.
  bool get isEmpty => total == 0;
}

/// Whether two snapshots taken by [snapshotOf] hold the same value.
bool debugSnapshotsEqual({required Object? a, required Object? b}) {
  if (a is ChangedSnapshot || b is ChangedSnapshot) return false;
  if (a is! Snapshot || b is! Snapshot) {
    return a is! Snapshot && b is! Snapshot && sameLeaf(a: a, b: b);
  }
  return switch (a) {
    IterableSnapshot(:final kind, :final elements) =>
      b is IterableSnapshot &&
          b.kind == kind &&
          _allEqual(a: elements, b: b.elements),
    MapSnapshot(:final keysAndValues) =>
      b is MapSnapshot && _allEqual(a: keysAndValues, b: b.keysAndValues),
    EntrySnapshot(:final key, :final value) =>
      b is EntrySnapshot &&
          debugSnapshotsEqual(a: key, b: b.key) &&
          debugSnapshotsEqual(a: value, b: b.value),
    VersionedSnapshot(:final object, :final version) =>
      b is VersionedSnapshot &&
          identical(b.object, object) &&
          b.version == version,
    ChangedSnapshot() => false,
  };
}

bool _allEqual({required List<Object?> a, required List<Object?> b}) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (!debugSnapshotsEqual(a: a[i], b: b[i])) return false;
  }
  return true;
}

/// The path-level differences between the snapshots [before] and [after].
///
/// The paths start at [root] and at most [maxChanges] changes are kept:
///
/// ```dart
/// debugSnapshotDiff(snapshotOf([false, true]), snapshotOf([true, true]))
///     .changes; // ['select[0] false → true']
/// ```
///
/// Other examples: `select['total'] 3 → 4`, `select.length 2 → 3`,
/// `select[2] added: 'c'`.
DebugSnapshotDiff debugSnapshotDiff({
  required Object? before,
  required Object? after,
  String root = 'select',
  int maxChanges = 6,
}) {
  final differ = _Differ(maxChanges)..compare(path: root, a: before, b: after);
  return DebugSnapshotDiff._(
    changes: differ.changes,
    total: differ.total,
    sameText: differ.total > 0 && differ.sameText == differ.total,
    record: differ.record,
  );
}

final class _Differ {
  final int maxChanges;
  final List<String> changes = [];
  int total = 0;
  int sameText = 0;
  bool record = false;

  _Differ(this.maxChanges);

  void compare({required String path, required Object? a, required Object? b}) {
    if (debugSnapshotsEqual(a: a, b: b)) return;
    if (b is ChangedSnapshot) {
      record = true;
      _add('$path is a record (never equal: return a list instead)');
    } else if (a is ChangedSnapshot) {
      _add('$path (no previous value) → ${debugDescribeSnapshot(b)}');
    } else if (a is IterableSnapshot &&
        b is IterableSnapshot &&
        a.kind == b.kind) {
      if (identical(a.kind, setKind)) {
        _compareUnordered(path: path, a: a.elements, b: b.elements);
      } else {
        _compareLists(path: path, a: a.elements, b: b.elements);
      }
    } else if (a is MapSnapshot && b is MapSnapshot) {
      _compareMaps(path: path, a: a.keysAndValues, b: b.keysAndValues);
    } else if (a is EntrySnapshot && b is EntrySnapshot) {
      compare(path: '$path.key', a: a.key, b: b.key);
      compare(path: '$path.value', a: a.value, b: b.value);
    } else if (a is VersionedSnapshot &&
        b is VersionedSnapshot &&
        identical(a.object, b.object)) {
      _add(
        '$path ${objectRuntimeType(b.object, 'Versioned')} '
        'version ${a.version} → ${b.version}',
      );
    } else {
      _compareLeaves(path: path, a: a, b: b);
    }
  }

  void _add(String change) {
    total++;
    if (changes.length < maxChanges) {
      changes.add(change);
    }
  }

  void _compareLeaves({
    required String path,
    required Object? a,
    required Object? b,
  }) {
    final before = debugDescribeSnapshot(a);
    final after = debugDescribeSnapshot(b);
    if (before == after) {
      sameText++;
      _add('$path $before → $after (same text, not ==)');
    } else {
      _add('$path $before → $after');
    }
  }

  void _compareLists({
    required String path,
    required List<Object?> a,
    required List<Object?> b,
  }) {
    if (a.length != b.length) {
      _add('$path.length ${a.length} → ${b.length}');
    }
    final common = a.length < b.length ? a.length : b.length;
    for (var i = 0; i < common; i++) {
      compare(path: '$path[$i]', a: a[i], b: b[i]);
    }
    for (var i = common; i < b.length; i++) {
      _add('$path[$i] added: ${debugDescribeSnapshot(b[i])}');
    }
    for (var i = common; i < a.length; i++) {
      _add('$path[$i] removed (was ${debugDescribeSnapshot(a[i])})');
    }
  }

  void _compareUnordered({
    required String path,
    required List<Object?> a,
    required List<Object?> b,
  }) {
    final before = [for (final element in a) debugDescribeSnapshot(element)];
    final after = [for (final element in b) debugDescribeSnapshot(element)];
    final changesBefore = total;
    for (final element in after) {
      if (!before.contains(element)) {
        _add('$path added: $element');
      }
    }
    for (final element in before) {
      if (!after.contains(element)) {
        _add('$path removed: $element');
      }
    }
    if (total != changesBefore) return;
    final description =
        '${debugDescribeSnapshot(IterableSnapshot(kind: setKind, elements: a))} → '
        '${debugDescribeSnapshot(IterableSnapshot(kind: setKind, elements: b))}';
    if (before.join() == after.join()) {
      sameText++;
      _add('$path $description (same text, not ==)');
    } else {
      _add('$path order changed: $description');
    }
  }

  void _compareMaps({
    required String path,
    required List<Object?> a,
    required List<Object?> b,
  }) {
    final before = _byDescribedKey(a);
    final after = _byDescribedKey(b);
    final changesBefore = total;
    after.forEach((key, value) {
      if (before.containsKey(key)) {
        compare(path: '$path[$key]', a: before[key], b: value);
      } else {
        _add('$path[$key] added: ${debugDescribeSnapshot(value)}');
      }
    });
    before.forEach((key, value) {
      if (!after.containsKey(key)) {
        _add('$path[$key] removed (was ${debugDescribeSnapshot(value)})');
      }
    });
    if (total == changesBefore) {
      _add(
        '$path key order changed: ${before.keys.join(', ')} → '
        '${after.keys.join(', ')}',
      );
    }
  }

  static Map<String, Object?> _byDescribedKey(List<Object?> keysAndValues) => {
    for (var i = 0; i < keysAndValues.length; i += 2)
      debugDescribeSnapshot(keysAndValues[i]): keysAndValues[i + 1],
  };
}
