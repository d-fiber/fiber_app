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
  test('a route of the router is named by its pattern with its parameters', () {
    // Arrange
    final settings = RouteSettings(
      name: '/store/42?tab=2',
      arguments: RouteState(
        uri: Uri.parse('/store/42?tab=2&q=a%20b'),
        pathParameters: const {'storeId': '42'},
        pattern: RoutePattern('/store/:storeId'),
      ),
    );

    // Act
    final description = describeNavigatorScreen(settings);

    // Assert
    expect(description?.name, const ScreenName('/store/:storeId'));
    expect(description?.parameters, const [
      ScreenParameter(
        name: ScreenParameterName('storeId'),
        value: '42',
        source: ScreenParameterSource.path,
      ),
      ScreenParameter(
        name: ScreenParameterName('tab'),
        value: '2',
        source: ScreenParameterSource.query,
      ),
      ScreenParameter(
        name: ScreenParameterName('q'),
        value: 'a b',
        source: ScreenParameterSource.query,
      ),
    ]);
  });

  test('a location no route opens is named as not found', () {
    // Arrange
    final settings = RouteSettings(
      arguments: RouteState(
        uri: Uri.parse('/missing/7?x=1'),
        pathParameters: const {},
      ),
    );

    // Act
    final description = describeNavigatorScreen(settings);

    // Assert
    expect(description?.name, notFoundScreen);
    expect(description?.parameters, isEmpty);
  });

  test('a route of another router is left to Analytika', () {
    // Arrange
    const settings = RouteSettings(name: '/plain');

    // Act
    final description = describeNavigatorScreen(settings);

    // Assert
    expect(description, isNull);
  });
}
