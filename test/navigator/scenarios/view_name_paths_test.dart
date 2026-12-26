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

import 'package:fiber_app/src/tooling/builders/navigator/model/view_declaration.dart';
import 'package:fiber_app/src/tooling/builders/navigator/naming/name_cases.dart';
import 'package:flutter_test/flutter_test.dart';

ViewDeclaration _view({required String name, required List<String> folders}) => ViewDeclaration(
  className: 'ItemView',
  library: Uri.parse('package:app/item_view.dart'),
  name: name,
  isInitial: false,
  folders: folders,
  parameters: const [],
);

void main() {
  group('a name moved to snake_case keeps its path, its location and its method', () {
    const before = <String, String>{
      'addTask': '/tasks/add-task',
      'cartReview': '/tasks/cart-review',
      'nearbyStores': '/tasks/nearby-stores',
      'draftEditor': '/tasks/draft-editor',
      'favoriteContacts': '/tasks/favorite-contacts',
      'signIn': '/tasks/sign-in',
      'stepV2': '/tasks/step-v2',
      'step2': '/tasks/step2',
      'openUrl': '/tasks/open-url',
      'a1B2': '/tasks/a1-b2',
      'settings': '/tasks/settings',
      'tasks': '/tasks',
    };

    for (final MapEntry(key: camel, value: path) in before.entries) {
      test('$camel becomes ${camel.snakeCase} at $path', () {
        // Arrange
        final snake = camel.snakeCase;

        // Act
        final old = _view(name: camel, folders: const ['tasks']);
        final moved = _view(name: snake, folders: const ['tasks']);

        // Assert
        expect(snake.isSnakeCase, isTrue);
        expect(moved.path.pattern, path);
        expect(moved.path.pattern, old.path.pattern);
        expect(moved.memberName, camel);
        expect(moved.isMain, old.isMain);
      });
    }
  });

  test('a main view keeps the path of its folder', () {
    // Arrange
    final view = _view(name: 'cart_review', folders: const ['shop', 'cart_review']);

    // Act
    final path = view.path.pattern;

    // Assert
    expect(view.isMain, isTrue);
    expect(path, '/shop/cart-review');
  });
}
