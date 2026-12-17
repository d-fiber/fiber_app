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
  test('two ColumnWidth with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = ColumnWidth(kind: TableColumnKind.fixed, value: 1);

    // Act
    const second = ColumnWidth(kind: TableColumnKind.fixed, value: 1);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const ColumnWidth(kind: TableColumnKind.intrinsic, value: 2), isNot(first));
  });

  test('copyWith of ColumnWidth changes kind alone', () {
    // Arrange
    const first = ColumnWidth(kind: TableColumnKind.fixed, value: 1);

    // Act
    final changed = first.copyWith(kind: TableColumnKind.intrinsic);

    // Assert
    expect(changed.kind, TableColumnKind.intrinsic);
    expect(changed.value, first.value);
  });

  test('copyWith of ColumnWidth sets and clears value alone', () {
    // Arrange
    const first = ColumnWidth(kind: TableColumnKind.fixed, value: 1);

    // Act
    final changed = first.copyWith(value: () => 2);
    final cleared = first.copyWith(value: () => null);

    // Assert
    expect(changed.value, 2);
    expect(changed.kind, first.kind);
    expect(cleared.value, isNull);
  });

  test('merge of ColumnWidth takes value from the other when it sets it', () {
    // Arrange
    const first = ColumnWidth(kind: TableColumnKind.fixed, value: 1);
    final other = const ColumnWidth(kind: TableColumnKind.fixed).copyWith(value: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.value, 2);
    expect(merged.kind, first.kind);
  });

  test('merge of ColumnWidth keeps every value when the other is null or sets none', () {
    // Arrange
    const first = ColumnWidth(kind: TableColumnKind.fixed, value: 1);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
