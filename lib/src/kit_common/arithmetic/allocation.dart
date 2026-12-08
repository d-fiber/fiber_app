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

import 'package:meta/meta.dart';

/// A way of sharing a whole count, such as cents, grams or microseconds, in
/// proportion to [ratios] without losing or creating a single unit.
///
/// Use it when a whole count must be cut in parts that add back up to it:
/// cutting 10.00 EUR in three on doubles gives 3.33 three times and loses a
/// cent. With an allocation the shares always add up to the total, each one
/// is less than one unit away from its exact part, and a share whose ratio
/// is zero gets nothing.
///
/// An app rarely needs it directly: `Money.allocate` and `Money.split` share
/// an amount with it.
///
/// ```dart
/// final thirds = Allocation.tryOf([1, 1, 1]);
/// thirds?.share(BigInt.from(1000)); // 334, 333, 333
/// Allocation.tryOf([2, -1]);        // null
/// ```
@immutable
final class Allocation {
  /// The ratios the shares follow, in their order, none negative.
  final List<int> ratios;

  /// The sum of [ratios], above zero.
  final BigInt _ratioTotal;

  const Allocation._({required this.ratios, required this._ratioTotal});

  /// The allocation in proportion to [ratios], or `null` when they share
  /// nothing: the list is empty, holds a negative ratio or adds up to zero.
  static Allocation? tryOf(List<int> ratios) {
    var total = BigInt.zero;
    for (final ratio in ratios) {
      if (ratio < 0) return null;
      total += BigInt.from(ratio);
    }
    return total == BigInt.zero
        ? null
        : Allocation._(ratios: ratios, ratioTotal: total);
  }

  /// [total] shared in proportion to [ratios], one share per ratio in the
  /// same order, the shares adding up to [total].
  List<BigInt> share(BigInt total) {
    final shares = <BigInt>[];
    final losses = <BigInt>[];
    var left = total;
    for (final ratio in ratios) {
      final exact = total * BigInt.from(ratio);
      final share = exact ~/ _ratioTotal;
      shares.add(share);
      losses.add(exact.remainder(_ratioTotal).abs());
      left -= share;
    }
    final unit = left.isNegative ? -BigInt.one : BigInt.one;
    for (final index in _byLargestLoss(losses)) {
      if (left == BigInt.zero) break;
      shares[index] += unit;
      left -= unit;
    }
    return shares;
  }

  /// The indexes of [losses] from the largest to the smallest, the earlier
  /// first on a tie, so leftover units go where the cut lost the most.
  static List<int> _byLargestLoss(List<BigInt> losses) =>
      List<int>.generate(losses.length, (index) => index)
        ..sort((first, second) {
          final byLoss = losses[second].compareTo(losses[first]);
          return byLoss != 0 ? byLoss : first.compareTo(second);
        });
}
