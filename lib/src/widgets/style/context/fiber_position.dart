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

import 'package:fiber_app/src/widgets/style/context/fiber_position_match.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// Where a widget sits among its siblings, such as a row in a list or a button in a group.
///
/// A list, a group of buttons or a segmented control gives it to each child, so that a style can round only the outer
/// corners or stripe the rows:
///
/// ```dart
/// const position = FiberPosition(index: 0, count: 3);
/// position.isFirst; // true
/// position.matches(FiberPositionMatch.odd); // true: the first counts as one
/// ```
final class FiberPosition with Parity {
  /// The place of the widget, from 0 for the first.
  final int index;

  /// The number of siblings, the widget included.
  final int count;

  /// The widget at [index] among [count] siblings.
  const FiberPosition({required this.index, required this.count})
    : assert(index >= 0, 'The index of a widget starts at 0.'),
      assert(index < count, 'The index of a widget is below the number of its siblings.');

  /// Whether the widget comes first.
  bool get isFirst => index == 0;

  /// Whether the widget comes last.
  bool get isLast => index == count - 1;

  /// Whether the widget is the single child.
  bool get isOnly => count == 1;

  /// Whether the widget is the second, the fourth and so on, counting from one.
  bool get isEven => index.isOdd;

  /// Whether the widget is the first, the third and so on, counting from one.
  bool get isOdd => index.isEven;

  /// Whether the widget sits at [match].
  bool matches(FiberPositionMatch match) => switch (match) {
    FiberPositionMatch.first => isFirst,
    FiberPositionMatch.last => isLast,
    FiberPositionMatch.only => isOnly,
    FiberPositionMatch.middle => !isFirst && !isLast,
    FiberPositionMatch.even => isEven,
    FiberPositionMatch.odd => isOdd,
  };

  @override
  void props(ParityProps props) => props
    ..value('index', index)
    ..value('count', count);
}
