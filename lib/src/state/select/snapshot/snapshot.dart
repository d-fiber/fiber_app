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

import 'package:fiber_app/src/state/select/versioned.dart';
import 'package:flutter/foundation.dart';

part 'snapshots/changed_snapshot.dart';
part 'snapshots/entry_snapshot.dart';
part 'snapshots/iterable_snapshot.dart';
part 'snapshots/map_snapshot.dart';
part 'snapshots/versioned_snapshot.dart';

/// Never the same as any value: the snapshot of a builder that has not built
/// successfully yet, so that the next notify rebuilds it.
const Object changedSnapshot = ChangedSnapshot();

/// The kind of an [IterableSnapshot] taken from a `List`: the `List` type
/// itself, whatever the runtime type of the list.
@internal
const Type listKind = List;

/// The kind of an [IterableSnapshot] taken from a `Set`: the `Set` type
/// itself, whatever the runtime type of the set.
@internal
const Type setKind = Set;

/// The copy [snapshotOf] makes of a collection or a [Versioned], so that a
/// change made in place before the next notify is still seen.
///
/// Two values are the same only when a builder cannot tell them apart,
/// which is stricter than `==`:
///
/// - order matters for every collection, sets and maps included: a builder
///   renders them in iteration order;
/// - a list, a set and another iterable with the same elements differ;
/// - `0.0` and `-0.0`, `1` and `1.0` differ because they print differently,
///   while `NaN` is the same as `NaN`;
/// - any other value is the same only if it has the same runtime type and is
///   `==`;
/// - a record may hold mutable collections that cannot be copied (its fields
///   are not reachable generically), so it never compares the same;
/// - a [Versioned] object is the same only if it is the same instance with
///   the same version.
@internal
sealed class Snapshot {
  /// Lets the cases be constant.
  const Snapshot();

  /// Whether [value] renders like the value this snapshot was taken from.
  bool matches(Object? value);

  /// Whether [other], another snapshot or a leaf value, holds the same value
  /// as this snapshot, see [debugSnapshotsEqual].
  bool isSameAs(Object? other);
}

/// Whether two snapshots taken by [snapshotOf] hold the same value.
bool debugSnapshotsEqual({required Object? a, required Object? b}) => switch (a) {
  final Snapshot snapshot => snapshot.isSameAs(b),
  _ => b is! Snapshot && sameLeaf(a: a, b: b),
};

/// Whether the snapshots [a] and [b] hold the same values, in the same order.
bool _allEqual({required List<Object?> a, required List<Object?> b}) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (!debugSnapshotsEqual(a: a[i], b: b[i])) return false;
  }
  return true;
}

/// What sets apart iterables with the same elements: a list and a set
/// render differently (`[1]`, `{1}`).
@internal
Type iterableKindOf(Iterable<Object?> iterable) => switch (iterable) {
  List() => listKind,
  Set() => setKind,
  _ => iterable.runtimeType,
};

/// A copy of [value] that [snapshotMatches] can later compare with a new
/// value, see [Snapshot] for the rules.
///
/// Numbers, strings, booleans and `null` are returned as they are.
Object? snapshotOf(Object? value) => switch (value) {
  null || num() || String() || bool() => value,
  // Before the collections: a collection that is Versioned is compared by
  // its version.
  final Versioned versioned => VersionedSnapshot(object: versioned, version: versioned.version),
  final List<Object?> list => IterableSnapshot(kind: listKind, elements: _snapshotsOfList(list)),
  final Iterable<Object?> iterable => IterableSnapshot(
    kind: iterableKindOf(iterable),
    elements: [for (final element in iterable) snapshotOf(element)],
  ),
  final Map<Object?, Object?> map => MapSnapshot(_snapshotsOfMap(map)),
  final MapEntry<Object?, Object?> entry => EntrySnapshot(key: snapshotOf(entry.key), value: snapshotOf(entry.value)),
  Record() => changedSnapshot,
  _ => value,
};

/// Whether [value] renders like the value [snapshot] was taken from.
bool snapshotMatches({required Object? snapshot, required Object? value}) => switch (snapshot) {
  final Snapshot copy => copy.matches(value),
  _ => sameLeaf(a: snapshot, b: value),
};

/// The snapshots of the elements of [list], by index.
List<Object?> _snapshotsOfList(List<Object?> list) {
  final length = list.length;
  final elements = List<Object?>.filled(length, null);
  for (var i = 0; i < length; i++) {
    elements[i] = snapshotOf(list[i]);
  }
  return elements;
}

/// The snapshots of the keys and values of [map], flattened as `[key0,
/// value0, key1, value1, ...]`.
List<Object?> _snapshotsOfMap(Map<Object?, Object?> map) {
  final keysAndValues = <Object?>[];
  map.forEach((key, value) {
    keysAndValues
      ..add(snapshotOf(key))
      ..add(snapshotOf(value));
  });
  return keysAndValues;
}

// Not for doubles: on the web, `0.0` and `-0.0` are identical.
/// [snapshotMatches], faster for the same int, string or enum.
@pragma('vm:prefer-inline')
bool _same({required Object? snapshot, required Object? value}) =>
    (identical(snapshot, value) && snapshot is! double) || snapshotMatches(snapshot: snapshot, value: value);

/// Whether the plain value [a] of a snapshot (not a collection) renders like
/// [b].
@internal
bool sameLeaf({required Object? a, required Object? b}) {
  if (a is double) {
    if (b is! double) return false;
    if (a == b) return a != 0 || a.isNegative == b.isNegative;
    return a.isNaN && b.isNaN;
  }
  if (identical(a, b)) return true;
  if (a == null ||
      b == null ||
      a is bool ||
      a is Enum ||
      b is double ||
      b is Iterable ||
      b is Map ||
      b is MapEntry ||
      b is Record ||
      b is Versioned) {
    return false;
  }
  if (a is String || a is int) return a == b;
  return a.runtimeType == b.runtimeType && a == b;
}
