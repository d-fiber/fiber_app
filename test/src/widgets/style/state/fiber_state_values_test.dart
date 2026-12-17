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

import 'state_samples.dart';

void main() {
  test('each interaction state wins over every state after it', () {
    const order = FiberState.interactionOrder;
    for (var first = 0; first < order.length; first++) {
      for (var second = first + 1; second < order.length; second++) {
        // Arrange
        final states = FiberActiveStates.of(<FiberState>[order[first], order[second]]);

        // Act
        final value = valuesFrom(0).resolve(states);

        // Assert
        expect(value, order[first].name, reason: '${order[first].name} before ${order[second].name}');
      }
    }
  });

  test('a state left null takes the value of the next state the widget is in', () {
    const order = FiberState.interactionOrder;
    for (var index = 0; index < order.length; index++) {
      // Arrange
      final states = FiberActiveStates.of(order);

      // Act
      final value = valuesFrom(index).resolve(states);

      // Assert
      expect(value, order[index].name, reason: 'given from ${order[index].name}');
    }
  });

  test('a widget in no state that has a value takes normal', () {
    // Arrange
    const values = FiberStateValues<String>(normal: 'normal', pressed: 'pressed');

    // Act
    final atRest = values.resolve(FiberActiveStates.none);
    final hovered = values.resolve(const FiberActiveStates(isHovered: true, isSelected: true));

    // Assert
    expect(atRest, 'normal');
    expect(hovered, 'normal');
  });

  test('a widget that shows its focus takes the focused value when no focusVisible value is given', () {
    // Arrange
    const values = FiberStateValues<String>(normal: 'normal', focused: 'focused');

    // Act
    final value = values.resolve(const FiberActiveStates(isFocusVisible: true));

    // Assert
    expect(value, 'focused');
  });

  test('valueOf gives the value of each interaction state and null for a value layer', () {
    // Arrange
    final values = valuesFrom(0);

    // Act
    final given = FiberState.interactionOrder.map(values.valueOf).toList();
    final layers = FiberState.layerOrder.map(values.valueOf).toList();

    // Assert
    expect(given, FiberState.interactionOrder.map((state) => state.name).toList());
    expect(layers, everyElement(isNull));
  });

  test('all gives one value in every state', () {
    // Arrange
    const values = FiberStateValues<String>.all('one');

    // Act
    final resolved = values.resolve(FiberActiveStates.of(FiberState.values));

    // Assert
    expect(resolved, 'one');
    expect(FiberState.interactionOrder.map(values.valueOf), everyElement(isNull));
  });

  test('copyWith sets the states given, to null too, and keeps the others', () {
    // Arrange
    const values = FiberStateValues<String>.all('normal');

    // Act
    final named = valuesNamed(values);
    final cleared = valuesCleared(named);
    final normal = named.copyWith(normal: 'rest');

    // Assert
    expect(named, valuesFrom(0));
    expect(cleared, values);
    expect(normal.normal, 'rest');
    expect(normal.pressed, 'pressed');
  });

  test('map turns each value and keeps the states left null', () {
    // Arrange
    final values = valuesFrom(3);

    // Act
    final mapped = values.map((value) => value.length);

    // Assert
    expect(mapped.normal, 'normal'.length);
    expect(mapped.disabled, isNull);
    expect(mapped.skeleton, 'skeleton'.length);
    expect(mapped.editMode, 'editMode'.length);
  });

  test('two FiberStateValues with the same values are equal, and differ once one value differs', () {
    // Arrange
    final first = valuesFrom(0);

    // Act
    final second = valuesFrom(0);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(valuesFrom(1), isNot(first));
  });
}
