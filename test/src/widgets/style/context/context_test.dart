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

import 'package:fiber_app/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const first = Position(index: 0, count: 2);
  const full = ResolveContext(
    states: ActiveStates(isHovered: true),
    position: first,
    windowClass: SizeClass.compact,
    containerClass: SizeClass.medium,
    orientation: Orientation.portrait,
    isAccessibilityTextSize: true,
    isButtonShapesShown: true,
    isDifferentiatedWithoutColor: true,
    pointerKind: PointerKind.mouse,
    isMouseConnected: true,
    isKeyboardConnected: true,
  );

  test('a condition with no field matches any context', () {
    // Arrange
    const condition = ContextCondition();

    // Act
    final isNoneMatched = condition.matches(ResolveContext.none);
    final isFullMatched = condition.matches(full);

    // Assert
    expect(isNoneMatched, isTrue);
    expect(isFullMatched, isTrue);
  });

  test('a condition with every field matches the context that meets them all', () {
    // Arrange
    const condition = ContextCondition(
      positions: <PositionMatch>[PositionMatch.last, PositionMatch.first],
      windowClasses: <SizeClass>[SizeClass.compact],
      containerClasses: <SizeClass>[SizeClass.medium, SizeClass.expanded],
      orientation: Orientation.portrait,
      isAccessibilityTextSize: true,
      isButtonShapesShown: true,
      isDifferentiatedWithoutColor: true,
      pointerKinds: <PointerKind>[PointerKind.mouse],
      isMouseConnected: true,
      isKeyboardConnected: true,
    );

    // Act
    final isMatched = condition.matches(full);

    // Assert
    expect(isMatched, isTrue);
  });

  test('a condition fails as soon as one field is not met', () {
    // Arrange
    const conditions = <ContextCondition>[
      ContextCondition(positions: <PositionMatch>[PositionMatch.last]),
      ContextCondition(windowClasses: <SizeClass>[SizeClass.large]),
      ContextCondition(containerClasses: <SizeClass>[SizeClass.compact]),
      ContextCondition(orientation: Orientation.landscape),
      ContextCondition(isAccessibilityTextSize: false),
      ContextCondition(isButtonShapesShown: false),
      ContextCondition(isDifferentiatedWithoutColor: false),
      ContextCondition(pointerKinds: <PointerKind>[PointerKind.touch, PointerKind.stylus]),
      ContextCondition(isMouseConnected: false),
      ContextCondition(isKeyboardConnected: false),
    ];

    // Act
    final matchResults = conditions.map((condition) => condition.matches(full)).toList();

    // Assert
    expect(matchResults, everyElement(isFalse));
  });

  test('a condition on something the context does not know does not match', () {
    // Arrange
    const conditions = <ContextCondition>[
      ContextCondition(positions: <PositionMatch>[PositionMatch.first]),
      ContextCondition(windowClasses: <SizeClass>[SizeClass.compact]),
      ContextCondition(containerClasses: <SizeClass>[SizeClass.compact]),
      ContextCondition(orientation: Orientation.portrait),
      ContextCondition(pointerKinds: <PointerKind>[PointerKind.touch]),
    ];

    // Act
    final isMatched = conditions.map((condition) => condition.matches(ResolveContext.none)).toList();

    // Assert
    expect(isMatched, everyElement(isFalse));
  });

  test('copyWith of ContextCondition sets the fields given, to null too', () {
    // Arrange
    const condition = ContextCondition(orientation: Orientation.portrait);

    // Act
    final set = condition.copyWith(
      positions: () => <PositionMatch>[PositionMatch.only],
      windowClasses: () => <SizeClass>[SizeClass.large],
      containerClasses: () => <SizeClass>[SizeClass.large],
      isAccessibilityTextSize: () => true,
      isButtonShapesShown: () => true,
      isDifferentiatedWithoutColor: () => true,
      pointerKinds: () => <PointerKind>[PointerKind.trackpad],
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
      const ContextCondition(
        positions: <PositionMatch>[PositionMatch.only],
        windowClasses: <SizeClass>[SizeClass.large],
        containerClasses: <SizeClass>[SizeClass.large],
        orientation: Orientation.portrait,
        isAccessibilityTextSize: true,
        isButtonShapesShown: true,
        isDifferentiatedWithoutColor: true,
        pointerKinds: <PointerKind>[PointerKind.trackpad],
        isMouseConnected: true,
        isKeyboardConnected: true,
      ),
    );
    expect(cleared, const ContextCondition());
    expect(set.copyWith(), set);
    expect(set.copyWith().hashCode, set.hashCode);
  });

  test('copyWith of ResolveContext sets the fields given, to null too', () {
    // Arrange
    const context = ResolveContext.none;

    // Act
    final set = context.copyWith(
      states: const ActiveStates(isHovered: true),
      position: () => first,
      windowClass: () => SizeClass.compact,
      containerClass: () => SizeClass.medium,
      orientation: () => Orientation.portrait,
      isAccessibilityTextSize: true,
      isButtonShapesShown: true,
      isDifferentiatedWithoutColor: true,
      pointerKind: () => PointerKind.mouse,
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
    expect(context, const ResolveContext());
  });

  test('ContextVariant copies and compares by value', () {
    // Arrange
    const variant = ContextVariant<int>(when: ContextCondition(isMouseConnected: true), value: 1);

    // Act
    final value = variant.copyWith(value: 2);
    final when = variant.copyWith(when: const ContextCondition());

    // Assert
    expect(value, const ContextVariant<int>(when: ContextCondition(isMouseConnected: true), value: 2));
    expect(when, const ContextVariant<int>(when: ContextCondition(), value: 1));
    expect(variant.copyWith(), variant);
    expect(variant.copyWith().hashCode, variant.hashCode);
  });
}
