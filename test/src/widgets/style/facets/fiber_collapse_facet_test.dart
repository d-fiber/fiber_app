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
  test('two FiberCollapseFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );

    // Act
    const second = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberCollapseFacet(
        chevronRotation: 2,
        chevronPosition: FiberChevronPosition.none,
        isStateKept: false,
        headerTapArea: FiberHeaderTapArea.chevronOnly,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberCollapseFacet sets and clears chevronRotation alone', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );

    // Act
    final changed = first.copyWith(chevronRotation: () => 2);
    final cleared = first.copyWith(chevronRotation: () => null);

    // Assert
    expect(changed.chevronRotation, 2);
    expect(changed.chevronPosition, first.chevronPosition);
    expect(changed.isStateKept, first.isStateKept);
    expect(changed.headerTapArea, first.headerTapArea);
    expect(cleared.chevronRotation, isNull);
  });

  test('merge of FiberCollapseFacet takes chevronRotation from the other when it sets it', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );
    final other = const FiberCollapseFacet().copyWith(chevronRotation: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.chevronRotation, 2);
    expect(merged.chevronPosition, first.chevronPosition);
    expect(merged.isStateKept, first.isStateKept);
    expect(merged.headerTapArea, first.headerTapArea);
  });

  test('copyWith of FiberCollapseFacet sets and clears chevronPosition alone', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );

    // Act
    final changed = first.copyWith(chevronPosition: () => FiberChevronPosition.none);
    final cleared = first.copyWith(chevronPosition: () => null);

    // Assert
    expect(changed.chevronPosition, FiberChevronPosition.none);
    expect(changed.chevronRotation, first.chevronRotation);
    expect(changed.isStateKept, first.isStateKept);
    expect(changed.headerTapArea, first.headerTapArea);
    expect(cleared.chevronPosition, isNull);
  });

  test('merge of FiberCollapseFacet takes chevronPosition from the other when it sets it', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );
    final other = const FiberCollapseFacet().copyWith(chevronPosition: () => FiberChevronPosition.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.chevronPosition, FiberChevronPosition.none);
    expect(merged.chevronRotation, first.chevronRotation);
    expect(merged.isStateKept, first.isStateKept);
    expect(merged.headerTapArea, first.headerTapArea);
  });

  test('copyWith of FiberCollapseFacet sets and clears isStateKept alone', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );

    // Act
    final changed = first.copyWith(isStateKept: () => false);
    final cleared = first.copyWith(isStateKept: () => null);

    // Assert
    expect(changed.isStateKept, false);
    expect(changed.chevronRotation, first.chevronRotation);
    expect(changed.chevronPosition, first.chevronPosition);
    expect(changed.headerTapArea, first.headerTapArea);
    expect(cleared.isStateKept, isNull);
  });

  test('merge of FiberCollapseFacet takes isStateKept from the other when it sets it', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );
    final other = const FiberCollapseFacet().copyWith(isStateKept: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isStateKept, false);
    expect(merged.chevronRotation, first.chevronRotation);
    expect(merged.chevronPosition, first.chevronPosition);
    expect(merged.headerTapArea, first.headerTapArea);
  });

  test('copyWith of FiberCollapseFacet sets and clears headerTapArea alone', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );

    // Act
    final changed = first.copyWith(headerTapArea: () => FiberHeaderTapArea.chevronOnly);
    final cleared = first.copyWith(headerTapArea: () => null);

    // Assert
    expect(changed.headerTapArea, FiberHeaderTapArea.chevronOnly);
    expect(changed.chevronRotation, first.chevronRotation);
    expect(changed.chevronPosition, first.chevronPosition);
    expect(changed.isStateKept, first.isStateKept);
    expect(cleared.headerTapArea, isNull);
  });

  test('merge of FiberCollapseFacet takes headerTapArea from the other when it sets it', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );
    final other = const FiberCollapseFacet().copyWith(headerTapArea: () => FiberHeaderTapArea.chevronOnly);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.headerTapArea, FiberHeaderTapArea.chevronOnly);
    expect(merged.chevronRotation, first.chevronRotation);
    expect(merged.chevronPosition, first.chevronPosition);
    expect(merged.isStateKept, first.isStateKept);
  });

  test('merge of FiberCollapseFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberCollapseFacet(
      chevronRotation: 1,
      chevronPosition: FiberChevronPosition.leading,
      isStateKept: true,
      headerTapArea: FiberHeaderTapArea.wholeHeader,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
