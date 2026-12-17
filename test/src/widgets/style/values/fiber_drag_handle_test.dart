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
  test('two FiberDragHandle with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );

    // Act
    const second = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberDragHandle(
        size: Size(2, 2),
        fill: FiberFill.none(),
        shape: FiberPillShape(),
        margin: EdgeInsets.all(2),
        isTapCyclingDetents: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberDragHandle sets and clears size alone', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );

    // Act
    final changed = first.copyWith(size: () => const Size(2, 2));
    final cleared = first.copyWith(size: () => null);

    // Assert
    expect(changed.size, const Size(2, 2));
    expect(changed.fill, first.fill);
    expect(changed.shape, first.shape);
    expect(changed.margin, first.margin);
    expect(changed.isTapCyclingDetents, first.isTapCyclingDetents);
    expect(cleared.size, isNull);
  });

  test('merge of FiberDragHandle takes size from the other when it sets it', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );
    final other = const FiberDragHandle().copyWith(size: () => const Size(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.size, const Size(2, 2));
    expect(merged.fill, first.fill);
    expect(merged.shape, first.shape);
    expect(merged.margin, first.margin);
    expect(merged.isTapCyclingDetents, first.isTapCyclingDetents);
  });

  test('copyWith of FiberDragHandle sets and clears fill alone', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.size, first.size);
    expect(changed.shape, first.shape);
    expect(changed.margin, first.margin);
    expect(changed.isTapCyclingDetents, first.isTapCyclingDetents);
    expect(cleared.fill, isNull);
  });

  test('merge of FiberDragHandle takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );
    final other = const FiberDragHandle().copyWith(fill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberFill.none());
    expect(merged.size, first.size);
    expect(merged.shape, first.shape);
    expect(merged.margin, first.margin);
    expect(merged.isTapCyclingDetents, first.isTapCyclingDetents);
  });

  test('copyWith of FiberDragHandle sets and clears shape alone', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );

    // Act
    final changed = first.copyWith(shape: () => const FiberPillShape());
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const FiberPillShape());
    expect(changed.size, first.size);
    expect(changed.fill, first.fill);
    expect(changed.margin, first.margin);
    expect(changed.isTapCyclingDetents, first.isTapCyclingDetents);
    expect(cleared.shape, isNull);
  });

  test('merge of FiberDragHandle takes shape from the other when it sets it', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );
    final other = const FiberDragHandle().copyWith(shape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const FiberPillShape());
    expect(merged.size, first.size);
    expect(merged.fill, first.fill);
    expect(merged.margin, first.margin);
    expect(merged.isTapCyclingDetents, first.isTapCyclingDetents);
  });

  test('copyWith of FiberDragHandle sets and clears margin alone', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );

    // Act
    final changed = first.copyWith(margin: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(margin: () => null);

    // Assert
    expect(changed.margin, const EdgeInsets.all(2));
    expect(changed.size, first.size);
    expect(changed.fill, first.fill);
    expect(changed.shape, first.shape);
    expect(changed.isTapCyclingDetents, first.isTapCyclingDetents);
    expect(cleared.margin, isNull);
  });

  test('merge of FiberDragHandle takes margin from the other when it sets it', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );
    final other = const FiberDragHandle().copyWith(margin: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.margin, const EdgeInsets.all(2));
    expect(merged.size, first.size);
    expect(merged.fill, first.fill);
    expect(merged.shape, first.shape);
    expect(merged.isTapCyclingDetents, first.isTapCyclingDetents);
  });

  test('copyWith of FiberDragHandle sets and clears isTapCyclingDetents alone', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );

    // Act
    final changed = first.copyWith(isTapCyclingDetents: () => false);
    final cleared = first.copyWith(isTapCyclingDetents: () => null);

    // Assert
    expect(changed.isTapCyclingDetents, false);
    expect(changed.size, first.size);
    expect(changed.fill, first.fill);
    expect(changed.shape, first.shape);
    expect(changed.margin, first.margin);
    expect(cleared.isTapCyclingDetents, isNull);
  });

  test('merge of FiberDragHandle takes isTapCyclingDetents from the other when it sets it', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );
    final other = const FiberDragHandle().copyWith(isTapCyclingDetents: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTapCyclingDetents, false);
    expect(merged.size, first.size);
    expect(merged.fill, first.fill);
    expect(merged.shape, first.shape);
    expect(merged.margin, first.margin);
  });

  test('merge of FiberDragHandle keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberDragHandle(
      size: Size(1, 1),
      fill: FiberFill.color(Color(0xFF000001)),
      shape: FiberRectangleShape(),
      margin: EdgeInsets.all(1),
      isTapCyclingDetents: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
