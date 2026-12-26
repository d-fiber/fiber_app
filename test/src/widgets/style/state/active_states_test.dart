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

import 'state_samples.dart';

void main() {
  const unread = CustomState('unread');
  const pinned = CustomState('pinned');

  test('none is in no state, not required and in no state of the app', () {
    // Arrange
    const states = ActiveStates.none;

    // Act
    final active = states.states;

    // Assert
    expect(active, isEmpty);
    expect(states.isRequired, isFalse);
    expect(states.customStates, isEmpty);
    expect(states, const ActiveStates());
  });

  test('of sets the flag of each state given and no other', () {
    for (final state in StyleState.values) {
      // Arrange
      final given = <StyleState>[state];

      // Act
      final states = ActiveStates.of(states: given);

      // Assert
      final expected = state == StyleState.focusVisible ? <StyleState>[state, StyleState.focused] : given;
      expect(states.states, unorderedEquals(expected), reason: state.name);
      for (final other in StyleState.values.where((other) => !expected.contains(other))) {
        expect(states.isActive(other), isFalse, reason: '${state.name} sets ${other.name}');
      }
    }
  });

  test('of keeps the required flag and the states of the app', () {
    // Arrange
    const custom = <CustomState>[unread];

    // Act
    final states = ActiveStates.of(
      states: const <StyleState>[StyleState.pressed],
      isRequired: true,
      customStates: custom,
    );

    // Assert
    expect(states.isRequired, isTrue);
    expect(states.customStates, custom);
    expect(states.isCustomActive(unread), isTrue);
    expect(states.isCustomActive(pinned), isFalse);
  });

  test('a widget that shows its focus has it, and one that has it may not show it', () {
    // Arrange
    const visible = ActiveStates(isFocusVisible: true);
    const focused = ActiveStates(isFocused: true);

    // Act
    final visibleStates = visible.states;
    final focusedStates = focused.states;

    // Assert
    expect(visibleStates, <StyleState>[StyleState.focusVisible, StyleState.focused]);
    expect(focusedStates, <StyleState>[StyleState.focused]);
    expect(focused.isActive(StyleState.focusVisible), isFalse);
  });

  test('copyWith sets every flag given and keeps the others', () {
    // Arrange
    const states = ActiveStates(customStates: <CustomState>[unread]);

    // Act
    final changed = everyFlagSet(states);
    final kept = changed.copyWith();
    final custom = states.copyWith(customStates: const <CustomState>[pinned]);

    // Assert
    expect(changed.states, StyleState.values);
    expect(changed.isRequired, isTrue);
    expect(changed.customStates, <CustomState>[unread]);
    expect(kept, changed);
    expect(custom.customStates, <CustomState>[pinned]);
    expect(custom.states, isEmpty);
  });

  test('union sets a flag set in either, and joins the states of the app once each', () {
    // Arrange
    const widget = ActiveStates(isHovered: true, customStates: <CustomState>[unread]);
    const part = ActiveStates(isDragged: true, isRequired: true, customStates: <CustomState>[pinned, unread]);

    // Act
    final joined = widget.union(part);

    // Assert
    expect(joined.states, <StyleState>[StyleState.dragged, StyleState.hovered]);
    expect(joined.isRequired, isTrue);
    expect(joined.customStates, <CustomState>[unread, pinned]);
  });

  test('union with every flag of the other sets every flag, and with none keeps these states', () {
    // Arrange
    final every = everyFlagSet(ActiveStates.none);
    const pressed = ActiveStates(isPressed: true);

    // Act
    final joined = pressed.union(every);
    final alone = pressed.union(ActiveStates.none);

    // Assert
    expect(joined, every);
    expect(alone, pressed);
  });

  test('two ActiveStates with the same flags are equal, and differ once one flag differs', () {
    // Arrange
    const first = ActiveStates(isPressed: true, customStates: <CustomState>[unread]);

    // Act
    const second = ActiveStates(isPressed: true, customStates: <CustomState>[unread]);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const ActiveStates(isPressed: true), isNot(first));
    expect(const ActiveStates(customStates: <CustomState>[unread]), isNot(first));
  });

  test('two CustomState with the same name are equal', () {
    // Arrange
    const first = CustomState('unread');

    // Act
    const second = CustomState('unread');

    // Assert
    expect(second, first);
    expect(second.name, 'unread');
    expect(pinned, isNot(first));
  });
}
