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

import 'package:fiber_app/src/state/debug/support/debug_listeners.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calls each listener added, in order, until it is removed', () {
    // Arrange
    final listeners = DebugListeners<void Function(String event)>();
    final calls = <String>[];
    final removeFirst = listeners.add((event) => calls.add('first $event'));
    listeners.add((event) => calls.add('second $event'));

    // Act
    listeners.forEach((listener) => listener('a'));
    removeFirst();
    listeners.forEach((listener) => listener('b'));

    // Assert
    expect(calls, ['first a', 'second a', 'second b']);
  });

  test('lets a listener remove itself while the listeners are called', () {
    // Arrange
    final listeners = DebugListeners<VoidCallback>();
    final calls = <String>[];
    late final VoidCallback remove;
    remove = listeners.add(() {
      calls.add('self');
      remove();
    });
    listeners.add(() => calls.add('other'));

    // Act
    listeners
      ..forEach((listener) => listener())
      ..forEach((listener) => listener());

    // Assert
    expect(calls, ['self', 'other', 'other']);
  });

  test('is empty once every listener is removed', () {
    // Arrange
    final listeners = DebugListeners<VoidCallback>();
    final remove = listeners.add(() {});

    // Act
    remove();

    // Assert
    expect(listeners.isEmpty, isTrue);
  });
}
