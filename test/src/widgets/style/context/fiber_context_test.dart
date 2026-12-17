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
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const first = FiberPosition(index: 0, count: 2);
  const full = FiberResolveContext(
    states: FiberActiveStates(isHovered: true),
    position: first,
    windowClass: FiberSizeClass.compact,
    containerClass: FiberSizeClass.medium,
    orientation: Orientation.portrait,
    isAccessibilityTextSize: true,
    isButtonShapesShown: true,
    isDifferentiatedWithoutColor: true,
    pointerKind: FiberPointerKind.mouse,
    isMouseConnected: true,
    isKeyboardConnected: true,
  );

  test('a condition with no field matches any context', () {
    // Arrange
    const condition = FiberContextCondition();

    // Act
    final matchesNone = condition.matches(FiberResolveContext.none);
    final matchesFull = condition.matches(full);

    // Assert
    expect(matchesNone, isTrue);
    expect(matchesFull, isTrue);
  });

  test('a condition with every field matches the context that meets them all', () {
    // Arrange
    const condition = FiberContextCondition(
      positions: <FiberPositionMatch>[FiberPositionMatch.last, FiberPositionMatch.first],
      windowClasses: <FiberSizeClass>[FiberSizeClass.compact],
      containerClasses: <FiberSizeClass>[FiberSizeClass.medium, FiberSizeClass.expanded],
      orientation: Orientation.portrait,
      isAccessibilityTextSize: true,
      isButtonShapesShown: true,
      isDifferentiatedWithoutColor: true,
      pointerKinds: <FiberPointerKind>[FiberPointerKind.mouse],
      isMouseConnected: true,
      isKeyboardConnected: true,
    );

    // Act
    final matches = condition.matches(full);

    // Assert
    expect(matches, isTrue);
  });

  test('a condition fails as soon as one field is not met', () {
    // Arrange
    const conditions = <FiberContextCondition>[
      FiberContextCondition(positions: <FiberPositionMatch>[FiberPositionMatch.last]),
      FiberContextCondition(windowClasses: <FiberSizeClass>[FiberSizeClass.large]),
      FiberContextCondition(containerClasses: <FiberSizeClass>[FiberSizeClass.compact]),
      FiberContextCondition(orientation: Orientation.landscape),
      FiberContextCondition(isAccessibilityTextSize: false),
      FiberContextCondition(isButtonShapesShown: false),
      FiberContextCondition(isDifferentiatedWithoutColor: false),
      FiberContextCondition(pointerKinds: <FiberPointerKind>[FiberPointerKind.touch, FiberPointerKind.stylus]),
      FiberContextCondition(isMouseConnected: false),
      FiberContextCondition(isKeyboardConnected: false),
    ];

    // Act
    final matches = conditions.map((condition) => condition.matches(full)).toList();

    // Assert
    expect(matches, everyElement(isFalse));
  });

  test('a condition on something the context does not know does not match', () {
    // Arrange
    const conditions = <FiberContextCondition>[
      FiberContextCondition(positions: <FiberPositionMatch>[FiberPositionMatch.first]),
      FiberContextCondition(windowClasses: <FiberSizeClass>[FiberSizeClass.compact]),
      FiberContextCondition(containerClasses: <FiberSizeClass>[FiberSizeClass.compact]),
      FiberContextCondition(orientation: Orientation.portrait),
      FiberContextCondition(pointerKinds: <FiberPointerKind>[FiberPointerKind.touch]),
    ];

    // Act
    final matches = conditions.map((condition) => condition.matches(FiberResolveContext.none)).toList();

    // Assert
    expect(matches, everyElement(isFalse));
  });

  test('copyWith of FiberContextCondition sets the fields given, to null too', () {
    // Arrange
    const condition = FiberContextCondition(orientation: Orientation.portrait);

    // Act
    final set = condition.copyWith(
      positions: () => <FiberPositionMatch>[FiberPositionMatch.only],
      windowClasses: () => <FiberSizeClass>[FiberSizeClass.large],
      containerClasses: () => <FiberSizeClass>[FiberSizeClass.large],
      isAccessibilityTextSize: () => true,
      isButtonShapesShown: () => true,
      isDifferentiatedWithoutColor: () => true,
      pointerKinds: () => <FiberPointerKind>[FiberPointerKind.trackpad],
      isMouseConnected: () => true,
      isKeyboardConnected: () => true,
    );
    final cleared = set.copyWith(
      positions: () => null,
      windowClasses: () => null,
      containerClasses: () => null,
      orientation: () => null,
      isAccessibilityTextSize: () => null,
      isButtonShapesShown: () => null,
      isDifferentiatedWithoutColor: () => null,
      pointerKinds: () => null,
      isMouseConnected: () => null,
      isKeyboardConnected: () => null,
    );

    // Assert
    expect(
      set,
      const FiberContextCondition(
        positions: <FiberPositionMatch>[FiberPositionMatch.only],
        windowClasses: <FiberSizeClass>[FiberSizeClass.large],
        containerClasses: <FiberSizeClass>[FiberSizeClass.large],
        orientation: Orientation.portrait,
        isAccessibilityTextSize: true,
        isButtonShapesShown: true,
        isDifferentiatedWithoutColor: true,
        pointerKinds: <FiberPointerKind>[FiberPointerKind.trackpad],
        isMouseConnected: true,
        isKeyboardConnected: true,
      ),
    );
    expect(cleared, const FiberContextCondition());
    expect(set.copyWith(), set);
    expect(set.copyWith().hashCode, set.hashCode);
  });

  test('copyWith of FiberResolveContext sets the fields given, to null too', () {
    // Arrange
    const context = FiberResolveContext.none;

    // Act
    final set = context.copyWith(
      states: const FiberActiveStates(isHovered: true),
      position: () => first,
      windowClass: () => FiberSizeClass.compact,
      containerClass: () => FiberSizeClass.medium,
      orientation: () => Orientation.portrait,
      isAccessibilityTextSize: true,
      isButtonShapesShown: true,
      isDifferentiatedWithoutColor: true,
      pointerKind: () => FiberPointerKind.mouse,
      isMouseConnected: true,
      isKeyboardConnected: true,
    );
    final cleared = set.copyWith(
      position: () => null,
      windowClass: () => null,
      containerClass: () => null,
      orientation: () => null,
      pointerKind: () => null,
    );

    // Assert
    expect(set, full);
    expect(set.hashCode, full.hashCode);
    expect(set.copyWith(), full);
    expect(cleared.position, isNull);
    expect(cleared.windowClass, isNull);
    expect(cleared.containerClass, isNull);
    expect(cleared.orientation, isNull);
    expect(cleared.pointerKind, isNull);
    expect(cleared.states, full.states);
    expect(cleared.isMouseConnected, isTrue);
    expect(context, const FiberResolveContext());
  });

  test('FiberContextVariant copies and compares by value', () {
    // Arrange
    const variant = FiberContextVariant<int>(when: FiberContextCondition(isMouseConnected: true), value: 1);

    // Act
    final value = variant.copyWith(value: 2);
    final when = variant.copyWith(when: const FiberContextCondition());

    // Assert
    expect(value, const FiberContextVariant<int>(when: FiberContextCondition(isMouseConnected: true), value: 2));
    expect(when, const FiberContextVariant<int>(when: FiberContextCondition(), value: 1));
    expect(variant.copyWith(), variant);
    expect(variant.copyWith().hashCode, variant.hashCode);
  });
}
