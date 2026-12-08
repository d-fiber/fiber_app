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
  test('carries the code and decimals of a currency', () {
    // Arrange
    const currencies = [Currency.eur, Currency.jpy, Currency.bhd];

    // Act
    final codes = [for (final currency in currencies) currency.code];
    final digits = [for (final currency in currencies) currency.digits];

    // Assert
    expect(codes, ['EUR', 'JPY', 'BHD']);
    expect(digits, [2, 0, 3]);
  });

  test('names the Turkish lira apart from the try keyword', () {
    // Arrange
    const code = 'try';

    // Act
    final currency = Currency.ofCode(code);

    // Assert
    expect(currency, Currency.tryLira);
  });

  test('finds the currency of a region in any case', () {
    // Arrange
    const regions = ['FR', 'ch', 'US', 'JP', 'BR'];

    // Act
    final currencies = [
      for (final region in regions) Currency.ofRegion(region),
    ];

    // Assert
    expect(currencies, [
      Currency.eur,
      Currency.chf,
      Currency.usd,
      Currency.jpy,
      Currency.brl,
    ]);
  });

  test('gives null for an unknown region or code', () {
    // Arrange
    const unknown = 'ZZZ';

    // Act
    final region = Currency.ofRegion(unknown);
    final code = Currency.ofCode(unknown);

    // Assert
    expect(region, isNull);
    expect(code, isNull);
  });

  test('has one value per distinct three letter code', () {
    // Arrange
    final codes = [for (final currency in Currency.values) currency.code];

    // Act
    final distinct = codes.toSet();

    // Assert
    expect(distinct, hasLength(codes.length));
    expect(codes, everyElement(matches(RegExp(r'^[A-Z]{3}$'))));
  });
}
