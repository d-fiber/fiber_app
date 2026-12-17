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
  test('two FiberStateEventFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberStateEventFacet(
      rules: <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.enteredError)],
    );

    // Act
    const second = FiberStateEventFacet(
      rules: <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.enteredError)],
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberStateEventFacet(
        rules: <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.actionFailed)],
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberStateEventFacet sets and clears rules alone', () {
    // Arrange
    const first = FiberStateEventFacet(
      rules: <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.enteredError)],
    );

    // Act
    final changed = first.copyWith(
      rules: () => const <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.actionFailed)],
    );
    final cleared = first.copyWith(rules: () => null);

    // Assert
    expect(changed.rules, const <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.actionFailed)]);

    expect(cleared.rules, isNull);
  });

  test('merge of FiberStateEventFacet takes rules from the other when it sets it', () {
    // Arrange
    const first = FiberStateEventFacet(
      rules: <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.enteredError)],
    );
    final other = const FiberStateEventFacet().copyWith(
      rules: () => const <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.actionFailed)],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rules, const <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.actionFailed)]);
  });

  test('merge of FiberStateEventFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberStateEventFacet(
      rules: <FiberStateEventRule>[FiberStateEventRule(event: FiberStateEvent.enteredError)],
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
