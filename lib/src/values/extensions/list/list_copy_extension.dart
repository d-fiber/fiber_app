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
    return order.map((index) => this[index]).toList();
  }
}
