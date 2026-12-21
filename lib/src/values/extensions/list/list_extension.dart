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

import 'package:fiber_app/src/values/extensions/errors/extension_error.dart';

/// New lists made from the items of any iterable, in their order.
extension IterableGroupingExtension<T> on Iterable<T> {
  /// The items with [separator] between each two of them.
  ///
  /// The separator must be of the type of the items: type a list of
  /// widgets as such.
  ///
  /// ```dart
  /// Column(children: tasks.map<Widget>((task) => TaskTile(task)).separatedBy(const RawGap(8)));
  /// ['Paris', 'Lyon'].separatedBy('·'); // [Paris, ·, Lyon]
  /// ```
  List<T> separatedBy(T separator) {
    final items = <T>[];
    for (final item in this) {
      if (items.isNotEmpty) items.add(separator);
      items.add(item);
    }
    return items;
  }

  /// The first item of each key [keyOf] gives, keys compared with `==`.
  ///
  /// ```dart
  /// final oneByDay = events.distinctBy((event) => event.at.startOfDay);
  /// ```
  List<T> distinctBy<K>(K Function(T item) keyOf) {
    final firsts = <K, T>{};
    for (final item in this) {
      firsts.putIfAbsent(keyOf(item), () => item);
    }
    return [...firsts.values];
  }

  /// The items grouped by the key [keyOf] gives, the keys in the order
  /// they first appear.
  ///
  /// ```dart
  /// final byDay = tasks.groupedBy((task) => task.due.startOfDay);
  /// ```
  Map<K, List<T>> groupedBy<K>(K Function(T item) keyOf) {
    final groups = <K, List<T>>{};
    for (final item in this) {
      (groups[keyOf(item)] ??= []).add(item);
    }
    return groups;
  }

  /// The items cut in lists of [size], the last one shorter when they do
  /// not divide evenly.
  ///
  /// Throws an [InvalidChunkSizeError] when [size] is less than 1.
  ///
  /// ```dart
  /// final rows = photos.chunked(3);
  /// ```
  List<List<T>> chunked(int size) {
    if (size < 1) throw InvalidChunkSizeError(size);
    final chunks = <List<T>>[];
    var chunk = <T>[];
    for (final item in this) {
      chunk.add(item);
      if (chunk.length == size) {
        chunks.add(chunk);
        chunk = [];
      }
    }
    if (chunk.isNotEmpty) chunks.add(chunk);
    return chunks;
  }

  /// The sum of what [valueOf] gives for each item, `0` when there is
  /// none: a whole number for `int` values, a decimal one for `double`
  /// values.
  ///
  /// ```dart
  /// final minutes = tasks.sumBy((task) => task.minutes);
  /// ```
  R sumBy<R extends num>(R Function(T item) valueOf) {
    var total = 0 is R ? 0 : 0.0;
    for (final item in this) {
      total += valueOf(item);
    }
    return total as R;
  }
}

/// New lists made from a list, which stays as it is.
extension ListCopyExtension<T> on List<T> {
  /// A copy where each item [test] accepts is replaced by what [change]
  /// makes of it.
  ///
  /// ```dart
  /// tasks.updatedWhere(test: (task) => task.id == id, change: (task) => task.copyWith(isDone: true));
  /// ```
  List<T> updatedWhere({required bool Function(T item) test, required T Function(T item) change}) => [
    for (final item in this)
      if (test(item)) change(item) else item,
  ];

  /// A copy without [item] when the list holds it, else with [item] added
  /// at the end.
  ///
  /// ```dart
  /// selected = selected.toggled(tag);
  /// ```
  List<T> toggled(T item) => contains(item) ? [...where((each) => each != item)] : [...this, item];

  /// A copy sorted by the key [keyOf] gives, smallest first. Items with the
  /// same key keep their order.
  ///
  /// ```dart
  /// final byDue = tasks.sortedBy((task) => task.due);
  /// ```
  List<T> sortedBy<K extends Comparable<Object>>(K Function(T item) keyOf) => _sortedBy(keyOf: keyOf, sign: 1);

  /// A copy sorted by the key [keyOf] gives, largest first. Items with the
  /// same key keep their order.
  ///
  /// ```dart
  /// final latest = notes.sortedByDescending((note) => note.updatedAt);
  /// ```
  List<T> sortedByDescending<K extends Comparable<Object>>(K Function(T item) keyOf) =>
      _sortedBy(keyOf: keyOf, sign: -1);

  List<T> _sortedBy<K extends Comparable<Object>>({required K Function(T item) keyOf, required int sign}) {
    final keys = map(keyOf).toList();
    final order = List<int>.generate(length, (index) => index)
      ..sort((first, second) {
        final byKey = keys[first].compareTo(keys[second]) * sign;
        return byKey == 0 ? first - second : byKey;
      });
    return [for (final index in order) this[index]];
  }
}
