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

import 'package:fiber_app/src/values/format/cldr/plural_operands.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

void main() {
  test('reads the operands of a number with decimals', () {
    // Arrange
    const number = '1234.50';

    // Act
    final operands = PluralOperands.parse(number);

    // Assert
    expect(
      [operands.n, operands.i, operands.v, operands.w, operands.f, operands.t],
      [1234.5, 1234, 2, 1, 50, 5],
    );
  });

  test('tells 1 from 1.0 by the decimals shown', () {
    // Arrange
    const numbers = ['1', '1.0'];

    // Act
    final operands = numbers.map(PluralOperands.parse).toList();

    // Assert
    expect([operands.first.i, operands.first.v], [1, 0]);
    expect([operands.last.i, operands.last.v], [1, 1]);
  });

  test('reads a number written in French without its sign and spaces', () {
    // Arrange
    final symbols = NumberFormat.decimalPattern('fr').symbols;

    // Act
    final operands = PluralOperands.written(
      text: '-1\u{202F}234,50',
      symbols: symbols,
    );

    // Assert
    expect([operands.i, operands.v, operands.f], [1234, 2, 50]);
  });

  test('reads a number written with Arabic digits', () {
    // Arrange
    final symbols = NumberFormat.decimalPattern('ar_EG').symbols;

    // Act
    final operands = PluralOperands.written(
      text: '\u{0661}\u{066B}\u{0665}',
      symbols: symbols,
    );

    // Assert
    expect([operands.i, operands.v, operands.f], [1, 1, 5]);
  });
}
