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
  test('the two orders list every state once, the interaction states before the value layers', () {
    // Arrange
    const orders = <FiberState>[...FiberState.interactionOrder, ...FiberState.layerOrder];

    // Act
    final names = orders.map((state) => state.name).toList();

    // Assert
    expect(orders, FiberState.values);
    expect(names.toSet(), hasLength(FiberState.values.length));
    expect(FiberState.interactionOrder, hasLength(23));
    expect(FiberState.layerOrder, hasLength(13));
  });

  test('the order of the interaction states is the fixed one, from disabled to edit mode', () {
    // Arrange
    const expected = <String>[
      'disabled', 'readOnly', 'loading', 'skeleton', 'dropRejected', 'dragOver', 'dragged', 'longPressed', //
      'pressed', 'focusVisible', 'focused', 'focusWithin', 'highlighted', 'hovered', 'scrolledUnder', 'stuck', //
      'snapped', 'atScrollStart', 'atScrollEnd', 'scrolled', 'windowInactive', 'keyboardVisible', 'editMode',
    ];

    // Act
    final names = FiberState.interactionOrder.map((state) => state.name).toList();

    // Assert
    expect(names, expected);
  });

  test('the order of the value layers is the fixed one, from error to visited', () {
    // Arrange
    const expected = <String>[
      'error', 'warning', 'success', 'indeterminate', 'checked', 'selected', 'rangeStart', 'rangeEnd', 'inRange', //
      'current', 'open', 'empty', 'visited',
    ];

    // Act
    final names = FiberState.layerOrder.map((state) => state.name).toList();

    // Assert
    expect(names, expected);
  });

  test('isLayer is true for the value layers only', () {
    // Arrange
    const states = FiberState.values;

    // Act
    final layers = states.where((state) => state.isLayer).toList();

    // Assert
    expect(layers, FiberState.layerOrder);
  });

  test('FiberStateEvent lists the events that play once', () {
    // Arrange
    const events = FiberStateEvent.values;

    // Act
    final names = events.map((event) => event.name).toList();

    // Assert
    expect(names, <String>[
      'enteredError',
      'enteredSelected',
      'valueIncreased',
      'valueDecreased',
      'actionSucceeded',
      'actionFailed',
      'appearing',
      'disappearing',
    ]);
  });
}
