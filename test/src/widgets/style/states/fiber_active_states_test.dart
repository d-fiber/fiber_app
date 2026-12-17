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
  const unread = FiberCustomState('unread');
  const pinned = FiberCustomState('pinned');

  test('none is in no state, not required and in no state of the app', () {
    // Arrange
    const states = FiberActiveStates.none;

    // Act
    final active = states.states;

    // Assert
    expect(active, isEmpty);
    expect(states.isRequired, isFalse);
    expect(states.customStates, isEmpty);
    expect(states, const FiberActiveStates());
  });

  test('of sets the flag of each state given and no other', () {
    for (final state in FiberState.values) {
      // Arrange
      final given = <FiberState>[state];

      // Act
      final states = FiberActiveStates.of(given);

      // Assert
      final expected = state == FiberState.focusVisible ? <FiberState>[state, FiberState.focused] : given;
      expect(states.states, unorderedEquals(expected), reason: state.name);
      for (final other in FiberState.values.where((other) => !expected.contains(other))) {
        expect(states.isActive(other), isFalse, reason: '${state.name} sets ${other.name}');
      }
    }
  });

  test('of keeps the required flag and the states of the app', () {
    // Arrange
    const custom = <FiberCustomState>[unread];

    // Act
    final states = FiberActiveStates.of(const <FiberState>[FiberState.pressed], isRequired: true, customStates: custom);

    // Assert
    expect(states.isRequired, isTrue);
    expect(states.customStates, custom);
    expect(states.isCustomActive(unread), isTrue);
    expect(states.isCustomActive(pinned), isFalse);
  });

  test('a widget that shows its focus has it, and one that has it may not show it', () {
    // Arrange
    const visible = FiberActiveStates(isFocusVisible: true);
    const focused = FiberActiveStates(isFocused: true);

    // Act
    final visibleStates = visible.states;
    final focusedStates = focused.states;

    // Assert
    expect(visibleStates, <FiberState>[FiberState.focusVisible, FiberState.focused]);
    expect(focusedStates, <FiberState>[FiberState.focused]);
    expect(focused.isActive(FiberState.focusVisible), isFalse);
  });

  test('copyWith sets every flag given and keeps the others', () {
    // Arrange
    const states = FiberActiveStates(customStates: <FiberCustomState>[unread]);

    // Act
    final changed = everyFlagSet(states);
    final kept = changed.copyWith();
    final custom = states.copyWith(customStates: const <FiberCustomState>[pinned]);

    // Assert
    expect(changed.states, FiberState.values);
    expect(changed.isRequired, isTrue);
    expect(changed.customStates, <FiberCustomState>[unread]);
    expect(kept, changed);
    expect(custom.customStates, <FiberCustomState>[pinned]);
    expect(custom.states, isEmpty);
  });

  test('union sets a flag set in either, and joins the states of the app once each', () {
    // Arrange
    const widget = FiberActiveStates(isHovered: true, customStates: <FiberCustomState>[unread]);
    const part = FiberActiveStates(isDragged: true, isRequired: true, customStates: <FiberCustomState>[pinned, unread]);

    // Act
    final joined = widget.union(part);

    // Assert
    expect(joined.states, <FiberState>[FiberState.dragged, FiberState.hovered]);
    expect(joined.isRequired, isTrue);
    expect(joined.customStates, <FiberCustomState>[unread, pinned]);
  });

  test('union with every flag of the other sets every flag, and with none keeps these states', () {
    // Arrange
    final every = everyFlagSet(FiberActiveStates.none);
    const pressed = FiberActiveStates(isPressed: true);

    // Act
    final joined = pressed.union(every);
    final alone = pressed.union(FiberActiveStates.none);

    // Assert
    expect(joined, every);
    expect(alone, pressed);
  });

  test('two FiberActiveStates with the same flags are equal, and differ once one flag differs', () {
    // Arrange
    const first = FiberActiveStates(isPressed: true, customStates: <FiberCustomState>[unread]);

    // Act
    const second = FiberActiveStates(isPressed: true, customStates: <FiberCustomState>[unread]);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberActiveStates(isPressed: true), isNot(first));
    expect(const FiberActiveStates(customStates: <FiberCustomState>[unread]), isNot(first));
  });

  test('two FiberCustomState with the same name are equal', () {
    // Arrange
    const first = FiberCustomState('unread');

    // Act
    const second = FiberCustomState('unread');

    // Assert
    expect(second, first);
    expect(second.name, 'unread');
    expect(pinned, isNot(first));
  });
}
