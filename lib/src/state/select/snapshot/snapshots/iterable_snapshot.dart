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

  @override
  bool matches(Object? value) {
    if (value is! Iterable || iterableKindOf(value) != kind) return false;
    if (value is List) return _listMatches(value);
    var i = 0;
    for (final element in value) {
      if (i >= elements.length || !_same(snapshot: elements[i], value: element)) {
        return false;
      }
      i++;
    }
    return i == elements.length;
  }

  bool _listMatches(List<Object?> list) {
    final length = list.length;
    if (length != elements.length) return false;
    for (var i = 0; i < length; i++) {
      if (!_same(snapshot: elements[i], value: list[i])) return false;
    }
    return true;
  }

  @override
  bool isSameAs(Object? other) =>
      other is IterableSnapshot && other.kind == kind && _allEqual(a: elements, b: other.elements);
}
