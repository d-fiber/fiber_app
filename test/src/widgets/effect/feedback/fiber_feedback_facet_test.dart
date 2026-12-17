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
  test('two FiberFeedbackFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberFeedbackFacet(effects: <FiberFeedbackEffect>[FiberScaleFeedback(scale: 0.9)]);

    // Act
    const second = FiberFeedbackFacet(effects: <FiberFeedbackEffect>[FiberScaleFeedback(scale: 0.9)]);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberFeedbackFacet(effects: <FiberFeedbackEffect>[FiberOpacityFeedback(opacity: 0.5)]), isNot(first));
  });

  test('copyWith of FiberFeedbackFacet sets and clears effects alone', () {
    // Arrange
    const first = FiberFeedbackFacet(effects: <FiberFeedbackEffect>[FiberScaleFeedback(scale: 0.9)]);

    // Act
    final changed = first.copyWith(effects: () => const <FiberFeedbackEffect>[FiberOpacityFeedback(opacity: 0.5)]);
    final cleared = first.copyWith(effects: () => null);

    // Assert
    expect(changed.effects, const <FiberFeedbackEffect>[FiberOpacityFeedback(opacity: 0.5)]);

    expect(cleared.effects, isNull);
  });

  test('merge of FiberFeedbackFacet takes effects from the other when it sets it', () {
    // Arrange
    const first = FiberFeedbackFacet(effects: <FiberFeedbackEffect>[FiberScaleFeedback(scale: 0.9)]);
    final other = const FiberFeedbackFacet().copyWith(
      effects: () => const <FiberFeedbackEffect>[FiberOpacityFeedback(opacity: 0.5)],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.effects, const <FiberFeedbackEffect>[FiberOpacityFeedback(opacity: 0.5)]);
  });

  test('merge of FiberFeedbackFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberFeedbackFacet(effects: <FiberFeedbackEffect>[FiberScaleFeedback(scale: 0.9)]);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
