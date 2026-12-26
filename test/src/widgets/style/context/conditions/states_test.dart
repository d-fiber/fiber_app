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

import '../../state/state_samples.dart';

void main() {
  const unread = CustomState('unread');
  const pinned = CustomState('pinned');

  ResolveContext contextOf(List<StyleState> states) => ResolveContext(states: ActiveStates.of(states: states));

  test('each value layer wins over every layer after it', () {
    const order = StyleState.layerOrder;
    for (var first = 0; first < order.length; first++) {
      for (var second = first + 1; second < order.length; second++) {
        // Arrange
        final context = contextOf(<StyleState>[order[first], order[second]]);

        // Act
        final value = layersFrom(0).resolve(context);

        // Assert
        expect(value, order[first].name, reason: '${order[first].name} before ${order[second].name}');
      }
    }
  });

  test('a layer left null gives way to the next layer the widget is in', () {
    const order = StyleState.layerOrder;
    for (var index = 0; index < order.length; index++) {
      // Arrange
      final context = contextOf(order);

      // Act
      final value = layersFrom(index).resolve(context);

      // Assert
      expect(value, order[index].name, reason: 'given from ${order[index].name}');
    }
  });

  test('a widget in no layer given takes the base values, in the order of the interaction states', () {
    // Arrange
    final states = layersFrom(0);

    // Act
    final atRest = states.resolve(ResolveContext.none);
    final hovered = states.resolve(contextOf(const <StyleState>[StyleState.hovered]));
    final disabled = states.resolve(contextOf(const <StyleState>[StyleState.hovered, StyleState.disabled]));

    // Assert
    expect(atRest, 'normal');
    expect(hovered, 'hovered');
    expect(disabled, 'disabled');
  });

  test('a layer never falls back on the base values', () {
    // Arrange
    const states = States<String>(
      normal: 'normal',
      hovered: 'hovered',
      pressed: 'pressed',
      selected: StateValues<String>(normal: 'selected', hovered: 'selected hovered'),
    );

    // Act
    final selectedPressed = states.resolve(contextOf(const <StyleState>[StyleState.selected, StyleState.pressed]));
    final selectedHoveredPressed = states.resolve(
      contextOf(const <StyleState>[StyleState.selected, StyleState.hovered, StyleState.pressed]),
    );

    // Assert
    expect(selectedPressed, 'selected');
    expect(selectedHoveredPressed, 'selected hovered');
  });

  test('the layers of the app come after those of Fiber, in the order they are listed', () {
    // Arrange
    const states = States<String>(
      normal: 'normal',
      selected: StateValues<String>.all('selected'),
      custom: <CustomLayer<String>>[
        CustomLayer<String>(
          state: pinned,
          values: StateValues<String>(normal: 'pinned', pressed: 'held'),
        ),
        CustomLayer<String>(state: unread, values: StateValues<String>.all('unread')),
      ],
    );

    // Act
    final both = states.resolve(
      const ResolveContext(states: ActiveStates(customStates: <CustomState>[unread, pinned])),
    );
    final unreadOnly = states.resolve(const ResolveContext(states: ActiveStates(customStates: <CustomState>[unread])));
    final pressedPinned = states.resolve(
      const ResolveContext(states: ActiveStates(isPressed: true, customStates: <CustomState>[pinned])),
    );
    final selected = states.resolve(
      const ResolveContext(states: ActiveStates(isSelected: true, customStates: <CustomState>[pinned])),
    );

    // Assert
    expect(both, 'pinned');
    expect(unreadOnly, 'unread');
    expect(pressedPinned, 'held');
    expect(selected, 'selected');
  });

  test('the first variant whose condition the context meets takes the place of the values, before the states', () {
    // Arrange
    const states = States<String>(
      normal: 'normal',
      pressed: 'pressed',
      variants: <ContextVariant<States<String>>>[
        ContextVariant<States<String>>(
          when: ContextCondition(positions: <PositionMatch>[PositionMatch.first]),
          value: States<String>(normal: 'first', pressed: 'first pressed'),
        ),
        ContextVariant<States<String>>(
          when: ContextCondition(windowClasses: <SizeClass>[SizeClass.compact]),
          value: States<String>.all('compact'),
        ),
      ],
    );
    const first = Position(index: 0, count: 3);

    // Act
    final firstPressed = states.resolve(const ResolveContext(states: ActiveStates(isPressed: true), position: first));
    final firstCompact = states.resolve(const ResolveContext(position: first, windowClass: SizeClass.compact));
    final compact = states.resolve(const ResolveContext(windowClass: SizeClass.compact));
    final wide = states.resolve(
      const ResolveContext(states: ActiveStates(isPressed: true), windowClass: SizeClass.large),
    );
    final noContext = states.resolveStates(const ActiveStates(isPressed: true));

    // Assert
    expect(firstPressed, 'first pressed');
    expect(firstCompact, 'first');
    expect(compact, 'compact');
    expect(wide, 'pressed');
    expect(noContext, 'pressed');
  });

  test('layerOf gives each value layer and null for an interaction state', () {
    // Arrange
    final states = layersFrom(0);

    // Act
    final layers = StyleState.layerOrder.map((state) => states.layerOf(state)?.normal).toList();
    final interaction = StyleState.interactionOrder.map(states.layerOf).toList();

    // Assert
    expect(layers, StyleState.layerOrder.map((state) => state.name).toList());
    expect(interaction, everyElement(isNull));
  });

  test('base holds the interaction values', () {
    // Arrange
    final states = statesNamed(const States<String>.all('normal'));

    // Act
    final base = states.base;

    // Assert
    expect(base, valuesFrom(0));
  });

  test('all gives one value in every state and every layer', () {
    // Arrange
    const states = States<String>.all('one');

    // Act
    final resolved = states.resolve(contextOf(StyleState.values));

    // Assert
    expect(resolved, 'one');
    expect(StyleState.values.map(states.layerOf), everyElement(isNull));
    expect(states.custom, isNull);
    expect(states.variants, isNull);
  });

  test('copyWith sets the states and layers given, to null too, and keeps the others', () {
    // Arrange
    const states = States<String>(
      normal: 'normal',
      custom: <CustomLayer<String>>[CustomLayer<String>(state: unread, values: StateValues<String>.all('unread'))],
      variants: <ContextVariant<States<String>>>[
        ContextVariant<States<String>>(
          when: ContextCondition(isMouseConnected: true),
          value: States<String>.all('mouse'),
        ),
      ],
    );

    // Act
    final named = statesNamed(states);
    final cleared = statesCleared(named);
    final normal = named.copyWith(normal: 'rest');

    // Assert
    expect(named.base, valuesFrom(0));
    expect(
      StyleState.layerOrder.map((state) => named.layerOf(state)?.normal).toList(),
      StyleState.layerOrder.map((state) => state.name).toList(),
    );
    expect(named.custom, states.custom);
    expect(named.variants, states.variants);
    expect(cleared, const States<String>.all('normal'));
    expect(normal.normal, 'rest');
    expect(normal.pressed, 'pressed');
  });

  test('map turns each value, in the layers, the layers of the app and the variants too', () {
    // Arrange
    const states = States<String>(
      normal: 'normal',
      pressed: 'pressed',
      error: StateValues<String>(normal: 'error', hovered: 'error hovered'),
      custom: <CustomLayer<String>>[CustomLayer<String>(state: unread, values: StateValues<String>.all('unread'))],
      variants: <ContextVariant<States<String>>>[
        ContextVariant<States<String>>(
          when: ContextCondition(isKeyboardConnected: true),
          value: States<String>.all('keyboard'),
        ),
      ],
    );

    // Act
    final mapped = states.map((value) => value.length);

    // Assert
    expect(mapped.normal, 'normal'.length);
    expect(mapped.pressed, 'pressed'.length);
    expect(mapped.hovered, isNull);
    expect(mapped.error, const StateValues<int>(normal: 5, hovered: 13));
    expect(mapped.warning, isNull);
    expect(mapped.custom, const <CustomLayer<int>>[CustomLayer<int>(state: unread, values: StateValues<int>.all(6))]);
    expect(mapped.variants!.single.when, const ContextCondition(isKeyboardConnected: true));
    expect(mapped.variants!.single.value, const States<int>.all(8));
  });

  test('map of values with no layer of the app and no variant keeps them null', () {
    // Arrange
    const states = States<String>.all('one');

    // Act
    final mapped = states.map((value) => value.length);

    // Assert
    expect(mapped, const States<int>.all(3));
  });

  test('two States with the same values are equal, and differ once one value differs', () {
    // Arrange
    final first = layersFrom(0);

    // Act
    final second = layersFrom(0);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(layersFrom(1), isNot(first));
  });

  test('CustomLayer copies, maps and compares by value', () {
    // Arrange
    const layer = CustomLayer<String>(state: unread, values: StateValues<String>.all('bold'));

    // Act
    final state = layer.copyWith(state: pinned);
    final values = layer.copyWith(values: const StateValues<String>.all('light'));
    final kept = layer.copyWith();
    final mapped = layer.map((value) => value.length);

    // Assert
    expect(state.state, pinned);
    expect(state.values, layer.values);
    expect(values.values, const StateValues<String>.all('light'));
    expect(values.state, unread);
    expect(kept, layer);
    expect(kept.hashCode, layer.hashCode);
    expect(mapped, const CustomLayer<int>(state: unread, values: StateValues<int>.all(4)));
  });
  test('values built at run time equal their constant twins', () {
    // Arrange
    final name = <String>['un', 'read'].join();

    // Act
    final state = CustomState(name);
    final values = StateValues<String>.all(name);
    final states = States<String>.all(name);
    final responsive = Responsive<String>.all(name);

    // Assert
    expect(state, unread);
    expect(values, const StateValues<String>.all('unread'));
    expect(states, const States<String>.all('unread'));
    expect(responsive, const Responsive<String>.all('unread'));
  });
}
