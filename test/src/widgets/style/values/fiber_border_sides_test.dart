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
  test('two FiberBorderSides with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );

    // Act
    const second = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberBorderSides(
        top: FiberBorderSide(width: 2),
        bottom: FiberBorderSide(width: 2),
        start: FiberBorderSide(width: 2),
        end: FiberBorderSide(width: 2),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberBorderSides sets and clears top alone', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );

    // Act
    final changed = first.copyWith(top: () => const FiberBorderSide(width: 2));
    final cleared = first.copyWith(top: () => null);

    // Assert
    expect(changed.top, const FiberBorderSide(width: 2));
    expect(changed.bottom, first.bottom);
    expect(changed.start, first.start);
    expect(changed.end, first.end);
    expect(cleared.top, isNull);
  });

  test('merge of FiberBorderSides takes top from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );
    final other = const FiberBorderSides().copyWith(top: () => const FiberBorderSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.top, const FiberBorderSide(width: 2));
    expect(merged.bottom, first.bottom);
    expect(merged.start, first.start);
    expect(merged.end, first.end);
  });

  test('copyWith of FiberBorderSides sets and clears bottom alone', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );

    // Act
    final changed = first.copyWith(bottom: () => const FiberBorderSide(width: 2));
    final cleared = first.copyWith(bottom: () => null);

    // Assert
    expect(changed.bottom, const FiberBorderSide(width: 2));
    expect(changed.top, first.top);
    expect(changed.start, first.start);
    expect(changed.end, first.end);
    expect(cleared.bottom, isNull);
  });

  test('merge of FiberBorderSides takes bottom from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );
    final other = const FiberBorderSides().copyWith(bottom: () => const FiberBorderSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.bottom, const FiberBorderSide(width: 2));
    expect(merged.top, first.top);
    expect(merged.start, first.start);
    expect(merged.end, first.end);
  });

  test('copyWith of FiberBorderSides sets and clears start alone', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );

    // Act
    final changed = first.copyWith(start: () => const FiberBorderSide(width: 2));
    final cleared = first.copyWith(start: () => null);

    // Assert
    expect(changed.start, const FiberBorderSide(width: 2));
    expect(changed.top, first.top);
    expect(changed.bottom, first.bottom);
    expect(changed.end, first.end);
    expect(cleared.start, isNull);
  });

  test('merge of FiberBorderSides takes start from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );
    final other = const FiberBorderSides().copyWith(start: () => const FiberBorderSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.start, const FiberBorderSide(width: 2));
    expect(merged.top, first.top);
    expect(merged.bottom, first.bottom);
    expect(merged.end, first.end);
  });

  test('copyWith of FiberBorderSides sets and clears end alone', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );

    // Act
    final changed = first.copyWith(end: () => const FiberBorderSide(width: 2));
    final cleared = first.copyWith(end: () => null);

    // Assert
    expect(changed.end, const FiberBorderSide(width: 2));
    expect(changed.top, first.top);
    expect(changed.bottom, first.bottom);
    expect(changed.start, first.start);
    expect(cleared.end, isNull);
  });

  test('merge of FiberBorderSides takes end from the other when it sets it', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );
    final other = const FiberBorderSides().copyWith(end: () => const FiberBorderSide(width: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.end, const FiberBorderSide(width: 2));
    expect(merged.top, first.top);
    expect(merged.bottom, first.bottom);
    expect(merged.start, first.start);
  });

  test('merge of FiberBorderSides keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberBorderSides(
      top: FiberBorderSide(width: 1),
      bottom: FiberBorderSide(width: 1),
      start: FiberBorderSide(width: 1),
      end: FiberBorderSide(width: 1),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
