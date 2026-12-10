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

import 'package:fiber_app/src/values/kit_common/comparison/ordered.dart';
import 'package:flutter_test/flutter_test.dart';

/// A rank ordered by its [level], with a [name] that tells two equal ranks
/// apart.
final class _Rank with Ordered<_Rank> {
  final int level;
  final String name;

  const _Rank({required this.level, required this.name});

  @override
  int compareTo(_Rank other) => level.compareTo(other.level);
}

void main() {
  test('compares through compareTo', () {
    // Arrange
    const low = _Rank(level: 1, name: 'low');
    const high = _Rank(level: 2, name: 'high');

    // Act
    final comparisons = [low < high, low <= high, low > high, low >= high, high > low];

    // Assert
    expect(comparisons, [true, true, false, false, true]);
  });

  test('gives the smaller and the larger value', () {
    // Arrange
    const low = _Rank(level: 1, name: 'low');
    const high = _Rank(level: 2, name: 'high');

    // Act
    final smaller = high.min(low);
    final larger = low.max(high);

    // Assert
    expect([smaller.name, larger.name], ['low', 'high']);
  });

  test('keeps the value it is called on when both are equal', () {
    // Arrange
    const first = _Rank(level: 1, name: 'first');
    const second = _Rank(level: 1, name: 'second');

    // Act
    final smaller = first.min(second);
    final larger = first.max(second);

    // Assert
    expect([smaller.name, larger.name], ['first', 'first']);
  });
}
