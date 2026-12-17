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
  test('two FiberSwipeActionsFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    const second = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSwipeActionsFacet(
        revealMode: FiberSwipeReveal.stretch,
        isFullSwipeEnabled: false,
        fullSwipeThreshold: 2,
        actionExtent: 2,
        motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        isClosedOnScroll: false,
        isClosedOnOtherOpen: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberSwipeActionsFacet sets and clears revealMode alone', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    final changed = first.copyWith(revealMode: () => FiberSwipeReveal.stretch);
    final cleared = first.copyWith(revealMode: () => null);

    // Assert
    expect(changed.revealMode, FiberSwipeReveal.stretch);
    expect(changed.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(changed.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(changed.actionExtent, first.actionExtent);
    expect(changed.motion, first.motion);
    expect(changed.isClosedOnScroll, first.isClosedOnScroll);
    expect(changed.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
    expect(cleared.revealMode, isNull);
  });

  test('merge of FiberSwipeActionsFacet takes revealMode from the other when it sets it', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );
    final other = const FiberSwipeActionsFacet().copyWith(revealMode: () => FiberSwipeReveal.stretch);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.revealMode, FiberSwipeReveal.stretch);
    expect(merged.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(merged.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(merged.actionExtent, first.actionExtent);
    expect(merged.motion, first.motion);
    expect(merged.isClosedOnScroll, first.isClosedOnScroll);
    expect(merged.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
  });

  test('copyWith of FiberSwipeActionsFacet sets and clears isFullSwipeEnabled alone', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    final changed = first.copyWith(isFullSwipeEnabled: () => false);
    final cleared = first.copyWith(isFullSwipeEnabled: () => null);

    // Assert
    expect(changed.isFullSwipeEnabled, false);
    expect(changed.revealMode, first.revealMode);
    expect(changed.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(changed.actionExtent, first.actionExtent);
    expect(changed.motion, first.motion);
    expect(changed.isClosedOnScroll, first.isClosedOnScroll);
    expect(changed.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
    expect(cleared.isFullSwipeEnabled, isNull);
  });

  test('merge of FiberSwipeActionsFacet takes isFullSwipeEnabled from the other when it sets it', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );
    final other = const FiberSwipeActionsFacet().copyWith(isFullSwipeEnabled: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFullSwipeEnabled, false);
    expect(merged.revealMode, first.revealMode);
    expect(merged.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(merged.actionExtent, first.actionExtent);
    expect(merged.motion, first.motion);
    expect(merged.isClosedOnScroll, first.isClosedOnScroll);
    expect(merged.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
  });

  test('copyWith of FiberSwipeActionsFacet sets and clears fullSwipeThreshold alone', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    final changed = first.copyWith(fullSwipeThreshold: () => 2);
    final cleared = first.copyWith(fullSwipeThreshold: () => null);

    // Assert
    expect(changed.fullSwipeThreshold, 2);
    expect(changed.revealMode, first.revealMode);
    expect(changed.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(changed.actionExtent, first.actionExtent);
    expect(changed.motion, first.motion);
    expect(changed.isClosedOnScroll, first.isClosedOnScroll);
    expect(changed.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
    expect(cleared.fullSwipeThreshold, isNull);
  });

  test('merge of FiberSwipeActionsFacet takes fullSwipeThreshold from the other when it sets it', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );
    final other = const FiberSwipeActionsFacet().copyWith(fullSwipeThreshold: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fullSwipeThreshold, 2);
    expect(merged.revealMode, first.revealMode);
    expect(merged.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(merged.actionExtent, first.actionExtent);
    expect(merged.motion, first.motion);
    expect(merged.isClosedOnScroll, first.isClosedOnScroll);
    expect(merged.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
  });

  test('copyWith of FiberSwipeActionsFacet sets and clears actionExtent alone', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    final changed = first.copyWith(actionExtent: () => 2);
    final cleared = first.copyWith(actionExtent: () => null);

    // Assert
    expect(changed.actionExtent, 2);
    expect(changed.revealMode, first.revealMode);
    expect(changed.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(changed.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(changed.motion, first.motion);
    expect(changed.isClosedOnScroll, first.isClosedOnScroll);
    expect(changed.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
    expect(cleared.actionExtent, isNull);
  });

  test('merge of FiberSwipeActionsFacet takes actionExtent from the other when it sets it', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );
    final other = const FiberSwipeActionsFacet().copyWith(actionExtent: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.actionExtent, 2);
    expect(merged.revealMode, first.revealMode);
    expect(merged.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(merged.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(merged.motion, first.motion);
    expect(merged.isClosedOnScroll, first.isClosedOnScroll);
    expect(merged.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
  });

  test('copyWith of FiberSwipeActionsFacet sets and clears motion alone', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.revealMode, first.revealMode);
    expect(changed.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(changed.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(changed.actionExtent, first.actionExtent);
    expect(changed.isClosedOnScroll, first.isClosedOnScroll);
    expect(changed.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
    expect(cleared.motion, isNull);
  });

  test('merge of FiberSwipeActionsFacet takes motion from the other when it sets it', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );
    final other = const FiberSwipeActionsFacet().copyWith(
      motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(merged.revealMode, first.revealMode);
    expect(merged.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(merged.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(merged.actionExtent, first.actionExtent);
    expect(merged.isClosedOnScroll, first.isClosedOnScroll);
    expect(merged.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
  });

  test('copyWith of FiberSwipeActionsFacet sets and clears isClosedOnScroll alone', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    final changed = first.copyWith(isClosedOnScroll: () => false);
    final cleared = first.copyWith(isClosedOnScroll: () => null);

    // Assert
    expect(changed.isClosedOnScroll, false);
    expect(changed.revealMode, first.revealMode);
    expect(changed.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(changed.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(changed.actionExtent, first.actionExtent);
    expect(changed.motion, first.motion);
    expect(changed.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
    expect(cleared.isClosedOnScroll, isNull);
  });

  test('merge of FiberSwipeActionsFacet takes isClosedOnScroll from the other when it sets it', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );
    final other = const FiberSwipeActionsFacet().copyWith(isClosedOnScroll: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isClosedOnScroll, false);
    expect(merged.revealMode, first.revealMode);
    expect(merged.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(merged.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(merged.actionExtent, first.actionExtent);
    expect(merged.motion, first.motion);
    expect(merged.isClosedOnOtherOpen, first.isClosedOnOtherOpen);
  });

  test('copyWith of FiberSwipeActionsFacet sets and clears isClosedOnOtherOpen alone', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    final changed = first.copyWith(isClosedOnOtherOpen: () => false);
    final cleared = first.copyWith(isClosedOnOtherOpen: () => null);

    // Assert
    expect(changed.isClosedOnOtherOpen, false);
    expect(changed.revealMode, first.revealMode);
    expect(changed.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(changed.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(changed.actionExtent, first.actionExtent);
    expect(changed.motion, first.motion);
    expect(changed.isClosedOnScroll, first.isClosedOnScroll);
    expect(cleared.isClosedOnOtherOpen, isNull);
  });

  test('merge of FiberSwipeActionsFacet takes isClosedOnOtherOpen from the other when it sets it', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );
    final other = const FiberSwipeActionsFacet().copyWith(isClosedOnOtherOpen: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isClosedOnOtherOpen, false);
    expect(merged.revealMode, first.revealMode);
    expect(merged.isFullSwipeEnabled, first.isFullSwipeEnabled);
    expect(merged.fullSwipeThreshold, first.fullSwipeThreshold);
    expect(merged.actionExtent, first.actionExtent);
    expect(merged.motion, first.motion);
    expect(merged.isClosedOnScroll, first.isClosedOnScroll);
  });

  test('merge of FiberSwipeActionsFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberSwipeActionsFacet(
      revealMode: FiberSwipeReveal.behind,
      isFullSwipeEnabled: true,
      fullSwipeThreshold: 1,
      actionExtent: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      isClosedOnScroll: true,
      isClosedOnOtherOpen: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
