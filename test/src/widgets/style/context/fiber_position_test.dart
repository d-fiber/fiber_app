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
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the first of three is first and odd, neither last, only, middle nor even', () {
    // Arrange
    const position = FiberPosition(index: 0, count: 3);

    // Act
    final matches = FiberPositionMatch.values.where(position.matches).toList();

    // Assert
    expect(matches, <FiberPositionMatch>[FiberPositionMatch.first, FiberPositionMatch.odd]);
    expect(position.isFirst, isTrue);
    expect(position.isLast, isFalse);
  });

  test('the second of three is in the middle and even', () {
    // Arrange
    const position = FiberPosition(index: 1, count: 3);

    // Act
    final matches = FiberPositionMatch.values.where(position.matches).toList();

    // Assert
    expect(matches, <FiberPositionMatch>[FiberPositionMatch.middle, FiberPositionMatch.even]);
    expect(position.isEven, isTrue);
    expect(position.isOdd, isFalse);
  });

  test('the last of three is last and odd', () {
    // Arrange
    const position = FiberPosition(index: 2, count: 3);

    // Act
    final matches = FiberPositionMatch.values.where(position.matches).toList();

    // Assert
    expect(matches, <FiberPositionMatch>[FiberPositionMatch.last, FiberPositionMatch.odd]);
  });

  test('a single child is first, last, only and odd', () {
    // Arrange
    const position = FiberPosition(index: 0, count: 1);

    // Act
    final matches = FiberPositionMatch.values.where(position.matches).toList();

    // Assert
    expect(matches, <FiberPositionMatch>[
      FiberPositionMatch.first,
      FiberPositionMatch.last,
      FiberPositionMatch.only,
      FiberPositionMatch.odd,
    ]);
    expect(position.isOnly, isTrue);
  });

  test('a position outside its siblings is refused', () {
    // Arrange
    const count = 2;

    // Act
    FiberPosition below() => FiberPosition(index: -1, count: count);
    FiberPosition beyond() => FiberPosition(index: count, count: count);

    // Assert
    expect(below, throwsAssertionError);
    expect(beyond, throwsAssertionError);
  });

  test('two FiberPosition with the same place are equal', () {
    // Arrange
    const first = FiberPosition(index: 1, count: 4);

    // Act
    const second = FiberPosition(index: 1, count: 4);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberPosition(index: 2, count: 4), isNot(first));
  });

  test('ofWidth gives the class of Material 3 for each width, the bounds in the wider class', () {
    // Arrange
    const widths = <double>[0, 599.9, 600, 839.9, 840, 1199.9, 1200, 1599.9, 1600, 4000];

    // Act
    final classes = widths.map(FiberSizeClass.ofWidth).toList();

    // Assert
    expect(classes, <FiberSizeClass>[
      FiberSizeClass.compact,
      FiberSizeClass.compact,
      FiberSizeClass.medium,
      FiberSizeClass.medium,
      FiberSizeClass.expanded,
      FiberSizeClass.expanded,
      FiberSizeClass.large,
      FiberSizeClass.large,
      FiberSizeClass.extraLarge,
      FiberSizeClass.extraLarge,
    ]);
  });

  test('of gives the kind of pointer of each device of Flutter, a finger for an unknown one', () {
    // Arrange
    const devices = PointerDeviceKind.values;

    // Act
    final kinds = <PointerDeviceKind, FiberPointerKind>{
      for (final device in devices) device: FiberPointerKind.of(device),
    };

    // Assert
    expect(kinds, <PointerDeviceKind, FiberPointerKind>{
      PointerDeviceKind.touch: FiberPointerKind.touch,
      PointerDeviceKind.mouse: FiberPointerKind.mouse,
      PointerDeviceKind.stylus: FiberPointerKind.stylus,
      PointerDeviceKind.invertedStylus: FiberPointerKind.stylus,
      PointerDeviceKind.unknown: FiberPointerKind.touch,
      PointerDeviceKind.trackpad: FiberPointerKind.trackpad,
    });
  });
}
