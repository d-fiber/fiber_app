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
  test('the first of three is first and odd, neither last, only, middle nor even', () {
    // Arrange
    const position = Position(index: 0, count: 3);

    // Act
    final matches = PositionMatch.values.where(position.matches).toList();

    // Assert
    expect(matches, <PositionMatch>[PositionMatch.first, PositionMatch.odd]);
    expect(position.isFirst, isTrue);
    expect(position.isLast, isFalse);
  });

  test('the second of three is in the middle and even', () {
    // Arrange
    const position = Position(index: 1, count: 3);

    // Act
    final matches = PositionMatch.values.where(position.matches).toList();

    // Assert
    expect(matches, <PositionMatch>[PositionMatch.middle, PositionMatch.even]);
    expect(position.isEven, isTrue);
    expect(position.isOdd, isFalse);
  });

  test('the last of three is last and odd', () {
    // Arrange
    const position = Position(index: 2, count: 3);

    // Act
    final matches = PositionMatch.values.where(position.matches).toList();

    // Assert
    expect(matches, <PositionMatch>[PositionMatch.last, PositionMatch.odd]);
  });

  test('a single child is first, last, only and odd', () {
    // Arrange
    const position = Position(index: 0, count: 1);

    // Act
    final matches = PositionMatch.values.where(position.matches).toList();

    // Assert
    expect(matches, <PositionMatch>[PositionMatch.first, PositionMatch.last, PositionMatch.only, PositionMatch.odd]);
    expect(position.isOnly, isTrue);
  });

  test('a position outside its siblings is refused', () {
    // Arrange
    const count = 2;

    // Act
    Position below() => Position(index: -1, count: count);
    Position beyond() => Position(index: count, count: count);

    // Assert
    expect(below, throwsAssertionError);
    expect(beyond, throwsAssertionError);
  });

  test('two Position with the same place are equal', () {
    // Arrange
    const first = Position(index: 1, count: 4);

    // Act
    const second = Position(index: 1, count: 4);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const Position(index: 2, count: 4), isNot(first));
  });

  test('ofWidth gives the class of Material 3 for each width, the bounds in the wider class', () {
    // Arrange
    const widths = <double>[0, 599.9, 600, 839.9, 840, 1199.9, 1200, 1599.9, 1600, 4000];

    // Act
    final classes = widths.map(SizeClass.ofWidth).toList();

    // Assert
    expect(classes, <SizeClass>[
      SizeClass.compact,
      SizeClass.compact,
      SizeClass.medium,
      SizeClass.medium,
      SizeClass.expanded,
      SizeClass.expanded,
      SizeClass.large,
      SizeClass.large,
      SizeClass.extraLarge,
      SizeClass.extraLarge,
    ]);
  });

  test('of gives the kind of pointer of each device of Flutter, a finger for an unknown one', () {
    // Arrange
    const devices = PointerDeviceKind.values;

    // Act
    final kinds = <PointerDeviceKind, PointerKind>{for (final device in devices) device: PointerKind.of(device)};

    // Assert
    expect(kinds, <PointerDeviceKind, PointerKind>{
      PointerDeviceKind.touch: PointerKind.touch,
      PointerDeviceKind.mouse: PointerKind.mouse,
      PointerDeviceKind.stylus: PointerKind.stylus,
      PointerDeviceKind.invertedStylus: PointerKind.stylus,
      PointerDeviceKind.unknown: PointerKind.touch,
      PointerDeviceKind.trackpad: PointerKind.trackpad,
    });
  });
}
