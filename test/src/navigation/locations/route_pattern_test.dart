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

import 'package:fiber_app/generated.dart';
import 'package:fiber_app/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads the parameters of a matching path, decoded', () {
    // Arrange
    final pattern = RoutePattern('/shop/product/:id');

    // Act
    final parameters = pattern.match('/shop/product/a%20b');

    // Assert
    expect(parameters, {'id': 'a b'});
  });

  test('accepts a trailing slash', () {
    // Arrange
    final pattern = RoutePattern('/home');

    // Act
    final parameters = pattern.match('/home/');

    // Assert
    expect(parameters, isEmpty);
  });

  test('does not match another path or a longer one', () {
    // Arrange
    final pattern = RoutePattern('/shop/product/:id');

    // Act
    final other = pattern.match('/shop/cart');
    final longer = pattern.match('/shop/product/1/more');

    // Assert
    expect(other, isNull);
    expect(longer, isNull);
  });

  test('writes a location without the null query parameters', () {
    // Arrange
    const query = {'tab': '2', 'q': null};

    // Act
    final location = routeLocation(path: '/shop', query: query);

    // Assert
    expect(location, '/shop?tab=2');
  });

  test('reads values back, null when they cannot be read', () {
    // Arrange
    const directions = TextDirection.values;

    // Act
    final number = parseRouteInt('12');
    final notNumber = parseRouteInt('x');
    final isTrue = parseRouteBool('true');
    final direction = parseRouteEnum(values: directions, text: 'ltr');
    final notDirection = parseRouteEnum(values: directions, text: 'up');

    // Assert
    expect(number, 12);
    expect(notNumber, isNull);
    expect(isTrue, isTrue);
    expect(direction, TextDirection.ltr);
    expect(notDirection, isNull);
  });

  test('writes an enum by its name', () {
    // Arrange
    const direction = TextDirection.rtl;

    // Act
    final text = encodeRouteValue(direction);

    // Assert
    expect(text, 'rtl');
  });
}

enum TextDirection { ltr, rtl }
