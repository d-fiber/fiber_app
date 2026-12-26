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

import 'package:fiber_app/src/testing/performance/budget/budget_meter.dart';
import 'package:flutter/foundation.dart';

/// The checks asked from `expectRebuilds`, all optional.
@internal
final class RebuildExpectation {
  /// The number of builds expected of each given label.
  final Map<String, int>? exactly;

  /// The total builds expected of the labels not in [exactly].
  final int? others;

  /// The most builds allowed, all labels included.
  final int? max;

  /// The checks of [exactly], [others] and [max], each skipped when `null`.
  const RebuildExpectation({this.exactly, this.others, this.max});

  /// One line per check that [recording] does not pass.
  List<String> errorsIn(BudgetMeter recording) => [
    ..._exactlyErrors(recording.counts),
    if (_othersError(recording.counts) case final error?) error,
    if (max case final max? when recording.builds > max)
      'total: expected at most $max build(s), got ${recording.builds}',
  ];

  List<String> _exactlyErrors(Map<String, int> counts) => [
    for (final MapEntry(key: label, value: expected) in (exactly ?? const {}).entries)
      if ((counts[label] ?? 0) != expected) _describeExactlyError(label: label, expected: expected, counts: counts),
  ];

  String? _othersError(Map<String, int> counts) {
    final expected = others;
    if (expected == null) return null;
    final exactly = this.exactly;
    final actual = counts.entries
        .where((entry) => exactly == null || !exactly.containsKey(entry.key))
        .fold(0, (sum, entry) => sum + entry.value);
    return actual == expected ? null : 'others: expected $expected build(s), got $actual';
  }
}

String _describeExactlyError({required String label, required int expected, required Map<String, int> counts}) {
  final hint = counts.containsKey(label) || expected == 0 ? '' : ' (no builder labelled "$label" built)';
  return '$label: expected $expected build(s), got ${counts[label] ?? 0}$hint';
}
