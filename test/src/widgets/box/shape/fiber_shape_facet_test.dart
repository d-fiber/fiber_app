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
  test('two FiberShapeFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberShapeFacet(shape: FiberStates<FiberShape>.all(FiberRectangleShape()));

    // Act
    const second = FiberShapeFacet(shape: FiberStates<FiberShape>.all(FiberRectangleShape()));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberShapeFacet(shape: FiberStates<FiberShape>.all(FiberPillShape())), isNot(first));
  });

  test('copyWith of FiberShapeFacet sets and clears shape alone', () {
    // Arrange
    const first = FiberShapeFacet(shape: FiberStates<FiberShape>.all(FiberRectangleShape()));

    // Act
    final changed = first.copyWith(shape: () => const FiberStates<FiberShape>.all(FiberPillShape()));
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const FiberStates<FiberShape>.all(FiberPillShape()));

    expect(cleared.shape, isNull);
  });

  test('merge of FiberShapeFacet takes shape from the other when it sets it', () {
    // Arrange
    const first = FiberShapeFacet(shape: FiberStates<FiberShape>.all(FiberRectangleShape()));
    final other = const FiberShapeFacet().copyWith(shape: () => const FiberStates<FiberShape>.all(FiberPillShape()));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const FiberStates<FiberShape>.all(FiberPillShape()));
  });

  test('merge of FiberShapeFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberShapeFacet(shape: FiberStates<FiberShape>.all(FiberRectangleShape()));

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
