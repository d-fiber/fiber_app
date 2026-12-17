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
  test('two FiberRefreshFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    const second = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberRefreshFacet(
        kind: FiberRefreshKind.custom,
        color: Color(0xFF000002),
        backgroundColor: Color(0xFF000002),
        displacement: 2,
        edgeOffset: 2,
        triggerDistance: 2,
        strokeWidth: 2,
        triggerMode: FiberRefreshTriggerMode.anywhere,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberRefreshFacet sets and clears kind alone', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final changed = first.copyWith(kind: () => FiberRefreshKind.custom);
    final cleared = first.copyWith(kind: () => null);

    // Assert
    expect(changed.kind, FiberRefreshKind.custom);
    expect(changed.color, first.color);
    expect(changed.backgroundColor, first.backgroundColor);
    expect(changed.displacement, first.displacement);
    expect(changed.edgeOffset, first.edgeOffset);
    expect(changed.triggerDistance, first.triggerDistance);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.triggerMode, first.triggerMode);
    expect(cleared.kind, isNull);
  });

  test('merge of FiberRefreshFacet takes kind from the other when it sets it', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );
    final other = const FiberRefreshFacet().copyWith(kind: () => FiberRefreshKind.custom);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.kind, FiberRefreshKind.custom);
    expect(merged.color, first.color);
    expect(merged.backgroundColor, first.backgroundColor);
    expect(merged.displacement, first.displacement);
    expect(merged.edgeOffset, first.edgeOffset);
    expect(merged.triggerDistance, first.triggerDistance);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.triggerMode, first.triggerMode);
  });

  test('copyWith of FiberRefreshFacet sets and clears color alone', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.kind, first.kind);
    expect(changed.backgroundColor, first.backgroundColor);
    expect(changed.displacement, first.displacement);
    expect(changed.edgeOffset, first.edgeOffset);
    expect(changed.triggerDistance, first.triggerDistance);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.triggerMode, first.triggerMode);
    expect(cleared.color, isNull);
  });

  test('merge of FiberRefreshFacet takes color from the other when it sets it', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );
    final other = const FiberRefreshFacet().copyWith(color: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.color, const Color(0xFF000002));
    expect(merged.kind, first.kind);
    expect(merged.backgroundColor, first.backgroundColor);
    expect(merged.displacement, first.displacement);
    expect(merged.edgeOffset, first.edgeOffset);
    expect(merged.triggerDistance, first.triggerDistance);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.triggerMode, first.triggerMode);
  });

  test('copyWith of FiberRefreshFacet sets and clears backgroundColor alone', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final changed = first.copyWith(backgroundColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(backgroundColor: () => null);

    // Assert
    expect(changed.backgroundColor, const Color(0xFF000002));
    expect(changed.kind, first.kind);
    expect(changed.color, first.color);
    expect(changed.displacement, first.displacement);
    expect(changed.edgeOffset, first.edgeOffset);
    expect(changed.triggerDistance, first.triggerDistance);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.triggerMode, first.triggerMode);
    expect(cleared.backgroundColor, isNull);
  });

  test('merge of FiberRefreshFacet takes backgroundColor from the other when it sets it', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );
    final other = const FiberRefreshFacet().copyWith(backgroundColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.backgroundColor, const Color(0xFF000002));
    expect(merged.kind, first.kind);
    expect(merged.color, first.color);
    expect(merged.displacement, first.displacement);
    expect(merged.edgeOffset, first.edgeOffset);
    expect(merged.triggerDistance, first.triggerDistance);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.triggerMode, first.triggerMode);
  });

  test('copyWith of FiberRefreshFacet sets and clears displacement alone', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final changed = first.copyWith(displacement: () => 2);
    final cleared = first.copyWith(displacement: () => null);

    // Assert
    expect(changed.displacement, 2);
    expect(changed.kind, first.kind);
    expect(changed.color, first.color);
    expect(changed.backgroundColor, first.backgroundColor);
    expect(changed.edgeOffset, first.edgeOffset);
    expect(changed.triggerDistance, first.triggerDistance);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.triggerMode, first.triggerMode);
    expect(cleared.displacement, isNull);
  });

  test('merge of FiberRefreshFacet takes displacement from the other when it sets it', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );
    final other = const FiberRefreshFacet().copyWith(displacement: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.displacement, 2);
    expect(merged.kind, first.kind);
    expect(merged.color, first.color);
    expect(merged.backgroundColor, first.backgroundColor);
    expect(merged.edgeOffset, first.edgeOffset);
    expect(merged.triggerDistance, first.triggerDistance);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.triggerMode, first.triggerMode);
  });

  test('copyWith of FiberRefreshFacet sets and clears edgeOffset alone', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final changed = first.copyWith(edgeOffset: () => 2);
    final cleared = first.copyWith(edgeOffset: () => null);

    // Assert
    expect(changed.edgeOffset, 2);
    expect(changed.kind, first.kind);
    expect(changed.color, first.color);
    expect(changed.backgroundColor, first.backgroundColor);
    expect(changed.displacement, first.displacement);
    expect(changed.triggerDistance, first.triggerDistance);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.triggerMode, first.triggerMode);
    expect(cleared.edgeOffset, isNull);
  });

  test('merge of FiberRefreshFacet takes edgeOffset from the other when it sets it', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );
    final other = const FiberRefreshFacet().copyWith(edgeOffset: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.edgeOffset, 2);
    expect(merged.kind, first.kind);
    expect(merged.color, first.color);
    expect(merged.backgroundColor, first.backgroundColor);
    expect(merged.displacement, first.displacement);
    expect(merged.triggerDistance, first.triggerDistance);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.triggerMode, first.triggerMode);
  });

  test('copyWith of FiberRefreshFacet sets and clears triggerDistance alone', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final changed = first.copyWith(triggerDistance: () => 2);
    final cleared = first.copyWith(triggerDistance: () => null);

    // Assert
    expect(changed.triggerDistance, 2);
    expect(changed.kind, first.kind);
    expect(changed.color, first.color);
    expect(changed.backgroundColor, first.backgroundColor);
    expect(changed.displacement, first.displacement);
    expect(changed.edgeOffset, first.edgeOffset);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(changed.triggerMode, first.triggerMode);
    expect(cleared.triggerDistance, isNull);
  });

  test('merge of FiberRefreshFacet takes triggerDistance from the other when it sets it', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );
    final other = const FiberRefreshFacet().copyWith(triggerDistance: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.triggerDistance, 2);
    expect(merged.kind, first.kind);
    expect(merged.color, first.color);
    expect(merged.backgroundColor, first.backgroundColor);
    expect(merged.displacement, first.displacement);
    expect(merged.edgeOffset, first.edgeOffset);
    expect(merged.strokeWidth, first.strokeWidth);
    expect(merged.triggerMode, first.triggerMode);
  });

  test('copyWith of FiberRefreshFacet sets and clears strokeWidth alone', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final changed = first.copyWith(strokeWidth: () => 2);
    final cleared = first.copyWith(strokeWidth: () => null);

    // Assert
    expect(changed.strokeWidth, 2);
    expect(changed.kind, first.kind);
    expect(changed.color, first.color);
    expect(changed.backgroundColor, first.backgroundColor);
    expect(changed.displacement, first.displacement);
    expect(changed.edgeOffset, first.edgeOffset);
    expect(changed.triggerDistance, first.triggerDistance);
    expect(changed.triggerMode, first.triggerMode);
    expect(cleared.strokeWidth, isNull);
  });

  test('merge of FiberRefreshFacet takes strokeWidth from the other when it sets it', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );
    final other = const FiberRefreshFacet().copyWith(strokeWidth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.strokeWidth, 2);
    expect(merged.kind, first.kind);
    expect(merged.color, first.color);
    expect(merged.backgroundColor, first.backgroundColor);
    expect(merged.displacement, first.displacement);
    expect(merged.edgeOffset, first.edgeOffset);
    expect(merged.triggerDistance, first.triggerDistance);
    expect(merged.triggerMode, first.triggerMode);
  });

  test('copyWith of FiberRefreshFacet sets and clears triggerMode alone', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final changed = first.copyWith(triggerMode: () => FiberRefreshTriggerMode.anywhere);
    final cleared = first.copyWith(triggerMode: () => null);

    // Assert
    expect(changed.triggerMode, FiberRefreshTriggerMode.anywhere);
    expect(changed.kind, first.kind);
    expect(changed.color, first.color);
    expect(changed.backgroundColor, first.backgroundColor);
    expect(changed.displacement, first.displacement);
    expect(changed.edgeOffset, first.edgeOffset);
    expect(changed.triggerDistance, first.triggerDistance);
    expect(changed.strokeWidth, first.strokeWidth);
    expect(cleared.triggerMode, isNull);
  });

  test('merge of FiberRefreshFacet takes triggerMode from the other when it sets it', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );
    final other = const FiberRefreshFacet().copyWith(triggerMode: () => FiberRefreshTriggerMode.anywhere);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.triggerMode, FiberRefreshTriggerMode.anywhere);
    expect(merged.kind, first.kind);
    expect(merged.color, first.color);
    expect(merged.backgroundColor, first.backgroundColor);
    expect(merged.displacement, first.displacement);
    expect(merged.edgeOffset, first.edgeOffset);
    expect(merged.triggerDistance, first.triggerDistance);
    expect(merged.strokeWidth, first.strokeWidth);
  });

  test('merge of FiberRefreshFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberRefreshFacet(
      kind: FiberRefreshKind.material,
      color: Color(0xFF000001),
      backgroundColor: Color(0xFF000001),
      displacement: 1,
      edgeOffset: 1,
      triggerDistance: 1,
      strokeWidth: 1,
      triggerMode: FiberRefreshTriggerMode.onEdge,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
