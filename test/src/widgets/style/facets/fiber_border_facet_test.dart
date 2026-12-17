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
  test('two FiberBorderFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );

    // Act
    const second = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberBorderFacet(
        sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 2))),
        isPaintedOverContent: false,
        offset: 2,
        rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 2))],
        image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(2)),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberBorderFacet sets and clears sides alone', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );

    // Act
    final changed = first.copyWith(
      sides: () => const FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 2))),
    );
    final cleared = first.copyWith(sides: () => null);

    // Assert
    expect(changed.sides, const FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 2))));
    expect(changed.isPaintedOverContent, first.isPaintedOverContent);
    expect(changed.offset, first.offset);
    expect(changed.rings, first.rings);
    expect(changed.image, first.image);
    expect(cleared.sides, isNull);
  });

  test('merge of FiberBorderFacet takes sides from the other when it sets it', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );
    final other = const FiberBorderFacet().copyWith(
      sides: () => const FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 2))),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sides, const FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 2))));
    expect(merged.isPaintedOverContent, first.isPaintedOverContent);
    expect(merged.offset, first.offset);
    expect(merged.rings, first.rings);
    expect(merged.image, first.image);
  });

  test('copyWith of FiberBorderFacet sets and clears isPaintedOverContent alone', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );

    // Act
    final changed = first.copyWith(isPaintedOverContent: () => false);
    final cleared = first.copyWith(isPaintedOverContent: () => null);

    // Assert
    expect(changed.isPaintedOverContent, false);
    expect(changed.sides, first.sides);
    expect(changed.offset, first.offset);
    expect(changed.rings, first.rings);
    expect(changed.image, first.image);
    expect(cleared.isPaintedOverContent, isNull);
  });

  test('merge of FiberBorderFacet takes isPaintedOverContent from the other when it sets it', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );
    final other = const FiberBorderFacet().copyWith(isPaintedOverContent: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isPaintedOverContent, false);
    expect(merged.sides, first.sides);
    expect(merged.offset, first.offset);
    expect(merged.rings, first.rings);
    expect(merged.image, first.image);
  });

  test('copyWith of FiberBorderFacet sets and clears offset alone', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );

    // Act
    final changed = first.copyWith(offset: () => 2);
    final cleared = first.copyWith(offset: () => null);

    // Assert
    expect(changed.offset, 2);
    expect(changed.sides, first.sides);
    expect(changed.isPaintedOverContent, first.isPaintedOverContent);
    expect(changed.rings, first.rings);
    expect(changed.image, first.image);
    expect(cleared.offset, isNull);
  });

  test('merge of FiberBorderFacet takes offset from the other when it sets it', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );
    final other = const FiberBorderFacet().copyWith(offset: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.offset, 2);
    expect(merged.sides, first.sides);
    expect(merged.isPaintedOverContent, first.isPaintedOverContent);
    expect(merged.rings, first.rings);
    expect(merged.image, first.image);
  });

  test('copyWith of FiberBorderFacet sets and clears rings alone', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );

    // Act
    final changed = first.copyWith(
      rings: () => const <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 2))],
    );
    final cleared = first.copyWith(rings: () => null);

    // Assert
    expect(changed.rings, const <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 2))]);
    expect(changed.sides, first.sides);
    expect(changed.isPaintedOverContent, first.isPaintedOverContent);
    expect(changed.offset, first.offset);
    expect(changed.image, first.image);
    expect(cleared.rings, isNull);
  });

  test('merge of FiberBorderFacet takes rings from the other when it sets it', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );
    final other = const FiberBorderFacet().copyWith(
      rings: () => const <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 2))],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rings, const <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 2))]);
    expect(merged.sides, first.sides);
    expect(merged.isPaintedOverContent, first.isPaintedOverContent);
    expect(merged.offset, first.offset);
    expect(merged.image, first.image);
  });

  test('copyWith of FiberBorderFacet sets and clears image alone', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );

    // Act
    final changed = first.copyWith(
      image: () => const FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(2)),
    );
    final cleared = first.copyWith(image: () => null);

    // Assert
    expect(changed.image, const FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(2)));
    expect(changed.sides, first.sides);
    expect(changed.isPaintedOverContent, first.isPaintedOverContent);
    expect(changed.offset, first.offset);
    expect(changed.rings, first.rings);
    expect(cleared.image, isNull);
  });

  test('merge of FiberBorderFacet takes image from the other when it sets it', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );
    final other = const FiberBorderFacet().copyWith(
      image: () => const FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(2)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.image, const FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(2)));
    expect(merged.sides, first.sides);
    expect(merged.isPaintedOverContent, first.isPaintedOverContent);
    expect(merged.offset, first.offset);
    expect(merged.rings, first.rings);
  });

  test('merge of FiberBorderFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberBorderFacet(
      sides: FiberStates<FiberBorderSides>.all(FiberBorderSides.all(FiberBorderSide(width: 1))),
      isPaintedOverContent: true,
      offset: 1,
      rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(width: 1))],
      image: FiberBorderImage(source: FiberFill.none(), slice: EdgeInsets.all(1)),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
