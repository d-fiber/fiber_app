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

part of '../snapshot.dart';

/// A copied map.
@internal
final class MapSnapshot extends Snapshot {
  /// The snapshots of the keys and values in iteration order, as
  /// `[key0, value0, key1, value1, ...]`.
  final List<Object?> keysAndValues;

  /// The copy of a map, flattened in [keysAndValues].
  MapSnapshot(this.keysAndValues);

  @override
  bool matches(Object? value) {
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

  @override
  bool isSameAs(Object? other) => other is MapSnapshot && _allEqual(a: keysAndValues, b: other.keysAndValues);
}
