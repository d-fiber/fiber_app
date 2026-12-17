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
  test('two CollapseFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );

    // Act
    const second = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const CollapseFacet(
        chevronRotation: 2,
        chevronPosition: ChevronPosition.none,
        isStateKept: false,
        headerTapArea: HeaderTapArea.chevronOnly,
      ),
      isNot(first),
    );
  });

  test('copyWith of CollapseFacet sets and clears chevronRotation alone', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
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

  test('merge of CollapseFacet takes chevronRotation from the other when it sets it', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );
    final other = const CollapseFacet().copyWith(chevronRotation: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.chevronRotation, 2);
    expect(merged.chevronPosition, first.chevronPosition);
    expect(merged.isStateKept, first.isStateKept);
    expect(merged.headerTapArea, first.headerTapArea);
  });

  test('copyWith of CollapseFacet sets and clears chevronPosition alone', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );

    // Act
    final changed = first.copyWith(chevronPosition: () => ChevronPosition.none);
    final cleared = first.copyWith(chevronPosition: () => null);

    // Assert
    expect(changed.chevronPosition, ChevronPosition.none);
    expect(changed.chevronRotation, first.chevronRotation);
    expect(changed.isStateKept, first.isStateKept);
    expect(changed.headerTapArea, first.headerTapArea);
    expect(cleared.chevronPosition, isNull);
  });

  test('merge of CollapseFacet takes chevronPosition from the other when it sets it', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );
    final other = const CollapseFacet().copyWith(chevronPosition: () => ChevronPosition.none);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.chevronPosition, ChevronPosition.none);
    expect(merged.chevronRotation, first.chevronRotation);
    expect(merged.isStateKept, first.isStateKept);
    expect(merged.headerTapArea, first.headerTapArea);
  });

  test('copyWith of CollapseFacet sets and clears isStateKept alone', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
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

  test('merge of CollapseFacet takes isStateKept from the other when it sets it', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );
    final other = const CollapseFacet().copyWith(isStateKept: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isStateKept, false);
    expect(merged.chevronRotation, first.chevronRotation);
    expect(merged.chevronPosition, first.chevronPosition);
    expect(merged.headerTapArea, first.headerTapArea);
  });

  test('copyWith of CollapseFacet sets and clears headerTapArea alone', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );

    // Act
    final changed = first.copyWith(headerTapArea: () => HeaderTapArea.chevronOnly);
    final cleared = first.copyWith(headerTapArea: () => null);

    // Assert
    expect(changed.headerTapArea, HeaderTapArea.chevronOnly);
    expect(changed.chevronRotation, first.chevronRotation);
    expect(changed.chevronPosition, first.chevronPosition);
    expect(changed.isStateKept, first.isStateKept);
    expect(cleared.headerTapArea, isNull);
  });

  test('merge of CollapseFacet takes headerTapArea from the other when it sets it', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );
    final other = const CollapseFacet().copyWith(headerTapArea: () => HeaderTapArea.chevronOnly);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.headerTapArea, HeaderTapArea.chevronOnly);
    expect(merged.chevronRotation, first.chevronRotation);
    expect(merged.chevronPosition, first.chevronPosition);
    expect(merged.isStateKept, first.isStateKept);
  });

  test('merge of CollapseFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = CollapseFacet(
      chevronRotation: 1,
      chevronPosition: ChevronPosition.leading,
      isStateKept: true,
      headerTapArea: HeaderTapArea.wholeHeader,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
