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

import 'package:fiber_app/src/provider/select/versioned.dart';
import 'package:flutter/foundation.dart';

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
}

/// The snapshot that matches nothing, see [changedSnapshot].
@internal
final class ChangedSnapshot extends Snapshot {
  /// The only instance is [changedSnapshot].
  const ChangedSnapshot();
}

/// A copied iterable: a list, a set, a lazy iterable, `map.keys`...
@internal
final class IterableSnapshot extends Snapshot {
  /// [listKind], [setKind], or the runtime type of any other iterable, see
  /// [iterableKindOf].
  final Type kind;

  /// The snapshots of the elements, in iteration order.
  final List<Object?> elements;

  /// The copy of an iterable of the given [kind].
  IterableSnapshot({required this.kind, required this.elements});
}

/// A copied map.
@internal
final class MapSnapshot extends Snapshot {
  /// The snapshots of the keys and values in iteration order, as
  /// `[key0, value0, key1, value1, ...]`.
  final List<Object?> keysAndValues;

  /// The copy of a map, flattened in [keysAndValues].
  MapSnapshot(this.keysAndValues);
}

/// A copied `MapEntry`.
@internal
final class EntrySnapshot extends Snapshot {
  /// The snapshot of the key.
  final Object? key;

  /// The snapshot of the value.
  final Object? value;

  /// The copy of an entry.
  EntrySnapshot({required this.key, required this.value});
}

/// A [Versioned] object and its version when the snapshot was taken.
@internal
final class VersionedSnapshot extends Snapshot {
  /// The object itself, compared by identity.
  final Versioned object;

  /// [Versioned.version] when the snapshot was taken.
  final int version;

  /// The snapshot of [object] at [version].
  VersionedSnapshot({required this.object, required this.version});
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
Object? snapshotOf(Object? value) {
  if (value == null || value is num || value is String || value is bool) {
    return value;
  }
  if (value is Versioned) {
    return VersionedSnapshot(object: value, version: value.version);
  }
  if (value is List) {
    final length = value.length;
    final elements = List<Object?>.filled(length, null);
    for (var i = 0; i < length; i++) {
      elements[i] = snapshotOf(value[i]);
    }
    return IterableSnapshot(kind: listKind, elements: elements);
  }
  if (value is Iterable) {
    return IterableSnapshot(
      kind: iterableKindOf(value),
      elements: [for (final element in value) snapshotOf(element)],
    );
  }
  if (value is Map) {
    final keysAndValues = <Object?>[];
    value.forEach((key, value) {
      keysAndValues
        ..add(snapshotOf(key))
        ..add(snapshotOf(value));
    });
    return MapSnapshot(keysAndValues);
  }
  if (value is MapEntry) {
    return EntrySnapshot(
      key: snapshotOf(value.key),
      value: snapshotOf(value.value),
    );
  }
  if (value is Record) return changedSnapshot;
  return value;
}

/// Whether [value] renders like the value [snapshot] was taken from.
bool snapshotMatches({required Object? snapshot, required Object? value}) {
  if (snapshot is! Snapshot) return sameLeaf(a: snapshot, b: value);
  return switch (snapshot) {
    IterableSnapshot(:final kind, :final elements) => _iterableMatches(
      kind: kind,
      elements: elements,
      value: value,
    ),
    MapSnapshot(:final keysAndValues) => _mapMatches(
      keysAndValues: keysAndValues,
      value: value,
    ),
    EntrySnapshot(:final key, value: final entryValue) =>
      value is MapEntry &&
          snapshotMatches(snapshot: key, value: value.key) &&
          snapshotMatches(snapshot: entryValue, value: value.value),
    VersionedSnapshot(:final object, :final version) =>
      identical(value, object) && object.version == version,
    ChangedSnapshot() => false,
  };
}

bool _iterableMatches({
  required Type kind,
  required List<Object?> elements,
  required Object? value,
}) {
  if (value is! Iterable || iterableKindOf(value) != kind) return false;
  if (value is List) {
    final length = value.length;
    if (length != elements.length) return false;
    for (var i = 0; i < length; i++) {
      if (!_same(snapshot: elements[i], value: value[i])) return false;
    }
    return true;
  }
  var i = 0;
  for (final element in value) {
    if (i >= elements.length || !_same(snapshot: elements[i], value: element)) {
      return false;
    }
    i++;
  }
  return i == elements.length;
}

bool _mapMatches({
  required List<Object?> keysAndValues,
  required Object? value,
}) {
  if (value is! Map || value.length * 2 != keysAndValues.length) return false;
  var i = 0;
  for (final entry in value.entries) {
    if (i >= keysAndValues.length ||
        !_same(snapshot: keysAndValues[i], value: entry.key) ||
        !_same(snapshot: keysAndValues[i + 1], value: entry.value)) {
      return false;
    }
    i += 2;
  }
  return i == keysAndValues.length;
}

// Not for doubles: on the web, `0.0` and `-0.0` are identical.
/// [snapshotMatches], faster for the same int, string or enum.
@pragma('vm:prefer-inline')
bool _same({required Object? snapshot, required Object? value}) =>
    (identical(snapshot, value) && snapshot is! double) ||
    snapshotMatches(snapshot: snapshot, value: value);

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
