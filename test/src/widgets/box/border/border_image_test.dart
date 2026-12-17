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
  test('two BorderImage with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );

    // Act
    const second = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const BorderImage(
        source: Fill.none(),
        slice: EdgeInsets.all(2),
        width: EdgeInsets.all(2),
        outset: EdgeInsets.all(2),
        repeat: BorderImageRepeat.space,
      ),
      isNot(first),
    );
  });

  test('copyWith of BorderImage changes source alone', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );

    // Act
    final changed = first.copyWith(source: const Fill.none());

    // Assert
    expect(changed.source, const Fill.none());
    expect(changed.slice, first.slice);
    expect(changed.width, first.width);
    expect(changed.outset, first.outset);
    expect(changed.repeat, first.repeat);
  });

  test('copyWith of BorderImage sets and clears slice alone', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );

    // Act
    final changed = first.copyWith(slice: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(slice: () => null);

    // Assert
    expect(changed.slice, const EdgeInsets.all(2));
    expect(changed.source, first.source);
    expect(changed.width, first.width);
    expect(changed.outset, first.outset);
    expect(changed.repeat, first.repeat);
    expect(cleared.slice, isNull);
  });

  test('merge of BorderImage takes slice from the other when it sets it', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );
    final other = const BorderImage(source: Fill.color(Color(0xFF000001)))
        .copyWith(slice: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.slice, const EdgeInsets.all(2));
    expect(merged.source, first.source);
    expect(merged.width, first.width);
    expect(merged.outset, first.outset);
    expect(merged.repeat, first.repeat);
  });

  test('copyWith of BorderImage sets and clears width alone', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );

    // Act
    final changed = first.copyWith(width: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(width: () => null);

    // Assert
    expect(changed.width, const EdgeInsets.all(2));
    expect(changed.source, first.source);
    expect(changed.slice, first.slice);
    expect(changed.outset, first.outset);
    expect(changed.repeat, first.repeat);
    expect(cleared.width, isNull);
  });

  test('merge of BorderImage takes width from the other when it sets it', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );
    final other = const BorderImage(source: Fill.color(Color(0xFF000001)))
        .copyWith(width: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.width, const EdgeInsets.all(2));
    expect(merged.source, first.source);
    expect(merged.slice, first.slice);
    expect(merged.outset, first.outset);
    expect(merged.repeat, first.repeat);
  });

  test('copyWith of BorderImage sets and clears outset alone', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );

    // Act
    final changed = first.copyWith(outset: () => const EdgeInsets.all(2));
    final cleared = first.copyWith(outset: () => null);

    // Assert
    expect(changed.outset, const EdgeInsets.all(2));
    expect(changed.source, first.source);
    expect(changed.slice, first.slice);
    expect(changed.width, first.width);
    expect(changed.repeat, first.repeat);
    expect(cleared.outset, isNull);
  });

  test('merge of BorderImage takes outset from the other when it sets it', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );
    final other = const BorderImage(source: Fill.color(Color(0xFF000001)))
        .copyWith(outset: () => const EdgeInsets.all(2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.outset, const EdgeInsets.all(2));
    expect(merged.source, first.source);
    expect(merged.slice, first.slice);
    expect(merged.width, first.width);
    expect(merged.repeat, first.repeat);
  });

  test('copyWith of BorderImage sets and clears repeat alone', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );

    // Act
    final changed = first.copyWith(repeat: () => BorderImageRepeat.space);
    final cleared = first.copyWith(repeat: () => null);

    // Assert
    expect(changed.repeat, BorderImageRepeat.space);
    expect(changed.source, first.source);
    expect(changed.slice, first.slice);
    expect(changed.width, first.width);
    expect(changed.outset, first.outset);
    expect(cleared.repeat, isNull);
  });

  test('merge of BorderImage takes repeat from the other when it sets it', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );
    final other = const BorderImage(source: Fill.color(Color(0xFF000001)))
        .copyWith(repeat: () => BorderImageRepeat.space);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.repeat, BorderImageRepeat.space);
    expect(merged.source, first.source);
    expect(merged.slice, first.slice);
    expect(merged.width, first.width);
    expect(merged.outset, first.outset);
  });

  test('merge of BorderImage keeps every value when the other is null or sets none', () {
    // Arrange
    const first = BorderImage(
      source: Fill.color(Color(0xFF000001)),
      slice: EdgeInsets.all(1),
      width: EdgeInsets.all(1),
      outset: EdgeInsets.all(1),
      repeat: BorderImageRepeat.stretch,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
