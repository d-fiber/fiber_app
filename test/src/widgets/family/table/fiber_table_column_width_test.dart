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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberTableColumnWidth with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberTableColumnWidth(kind: FiberTableColumnKind.fixed, value: 1);

    // Act
    const second = FiberTableColumnWidth(kind: FiberTableColumnKind.fixed, value: 1);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberTableColumnWidth(kind: FiberTableColumnKind.intrinsic, value: 2), isNot(first));
  });

  test('copyWith of FiberTableColumnWidth changes kind alone', () {
    // Arrange
    const first = FiberTableColumnWidth(kind: FiberTableColumnKind.fixed, value: 1);

    // Act
    final changed = first.copyWith(kind: FiberTableColumnKind.intrinsic);

    // Assert
    expect(changed.kind, FiberTableColumnKind.intrinsic);
    expect(changed.value, first.value);
  });

  test('copyWith of FiberTableColumnWidth sets and clears value alone', () {
    // Arrange
    const first = FiberTableColumnWidth(kind: FiberTableColumnKind.fixed, value: 1);

    // Act
    final changed = first.copyWith(value: () => 2);
    final cleared = first.copyWith(value: () => null);

    // Assert
    expect(changed.value, 2);
    expect(changed.kind, first.kind);
    expect(cleared.value, isNull);
  });

  test('merge of FiberTableColumnWidth takes value from the other when it sets it', () {
    // Arrange
    const first = FiberTableColumnWidth(kind: FiberTableColumnKind.fixed, value: 1);
    final other = const FiberTableColumnWidth(kind: FiberTableColumnKind.fixed).copyWith(value: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.value, 2);
    expect(merged.kind, first.kind);
  });

  test('merge of FiberTableColumnWidth keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberTableColumnWidth(kind: FiberTableColumnKind.fixed, value: 1);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
