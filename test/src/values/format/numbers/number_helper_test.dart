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
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../format/support/normalize.dart';

NumberHelper _helper(String tag) => NumberHelper(FormatLanguage.fixed(tag));

void main() {
  test('groups thousands as the language does', () {
    // Arrange
    final french = _helper('fr');
    final english = _helper('en');

    // Act
    final frenchText = french.decimal(value: 1234.5);
    final englishText = english.decimal(value: 1234.5);

    // Assert
    expect(normalize(frenchText), '1 234,5');
    expect(englishText, '1,234.5');
  });

  test('writes fixed decimals and whole numbers', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final decimal = helper.decimal(value: 2, digits: 2);
    final integer = helper.integer(2.6);

    // Assert
    expect(decimal, '2.00');
    expect(integer, '3');
  });

  test('writes a percentage', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final text = helper.percent(ratio: 0.255, digits: 1);

    // Assert
    expect(normalize(text), '25,5 %');
  });

  test('shortens a large number', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final text = helper.compact(1200);

    // Assert
    expect(text, '1.2K');
  });

  test('reads a number written in the language', () {
    // Arrange
    final helper = _helper('fr');

    // Act
    final value = helper.parse('1 234,5');
    final none = helper.parse('abc');

    // Assert
    expect(value, 1234.5);
    expect(none, isNull);
  });

  test('keeps the decimals of each call apart', () {
    // Arrange
    final helper = _helper('en');

    // Act
    final none = helper.percent(ratio: 0.2555);
    final one = helper.percent(ratio: 0.2555, digits: 1);
    final two = helper.decimal(value: 2, digits: 2);
    final free = helper.decimal(value: 2);

    // Assert
    expect(none, '26%');
    expect(one, '25.6%');
    expect(two, '2.00');
    expect(free, '2');
  });
}
