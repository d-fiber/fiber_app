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

RouteEntry _entryAt(String location) => RouteEntry(
  state: RouteState(uri: Uri.parse(location), pathParameters: const {}),
  child: const SizedBox(),
  transition: NavigatorTransition.none,
);

void main() {
  test('a stack saved in the history gives back its locations', () {
    // Arrange
    final stack = RouteStack([_entryAt('/home'), _entryAt('/store/42?tab=2')]);

    // Act
    final locations = RouteStack.locationsSavedIn(stack.toJson());

    // Assert
    expect(locations, ['/home', '/store/42?tab=2']);
  });

  test('a history state that holds no saved stack gives no locations', () {
    // Arrange
    final states = <Object?>[null, 'text', RouteStack.empty.toJson()];

    // Act
    final locations = states.map(RouteStack.locationsSavedIn);

    // Assert
    expect(locations, everyElement(isNull));
  });

  test('pushing, replacing the top and removing an entry give new stacks', () {
    // Arrange
    final home = _entryAt('/home');
    final store = _entryAt('/store');
    final settings = _entryAt('/settings');
    final stack = RouteStack([home]);

    // Act
    final pushed = stack.pushed(store);
    final replaced = pushed.replacedTop(settings);
    final removed = replaced.without(settings);

    // Assert
    expect(pushed.entries, [home, store]);
    expect(replaced.entries, [home, settings]);
    expect(removed.entries, [home]);
    expect(stack.entries, [home]);
  });
}
