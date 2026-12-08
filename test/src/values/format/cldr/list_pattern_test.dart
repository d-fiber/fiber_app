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

import 'package:fiber_app/src/values/format/cldr/list_pattern.dart';
import 'package:flutter_test/flutter_test.dart';

const ListPattern _french = ListPattern(
  two: '{0} et {1}',
  start: '{0}, {1}',
  middle: '{0}, {1}',
  end: '{0} et {1}',
);

void main() {
  test('joins nothing and one part', () {
    // Arrange
    const empty = <String>[];

    // Act
    final none = _french.join(empty);
    final one = _french.join(['a']);

    // Assert
    expect(none, isEmpty);
    expect(one, 'a');
  });

  test('joins two parts with the two pattern', () {
    // Arrange
    const parts = ['1 heure', '5 minutes'];

    // Act
    final text = _french.join(parts);

    // Assert
    expect(text, '1 heure et 5 minutes');
  });

  test('joins four parts with start, middle and end', () {
    // Arrange
    const pattern = ListPattern(
      two: '{0}+{1}',
      start: '{0}<{1}',
      middle: '{0}|{1}',
      end: '{0}>{1}',
    );

    // Act
    final text = pattern.join(['a', 'b', 'c', 'd']);

    // Assert
    expect(text, 'a<b|c>d');
  });

  test('keeps braces inside a part', () {
    // Arrange
    const parts = ['{1}', 'b'];

    // Act
    final text = _french.join(parts);

    // Assert
    expect(text, '{1} et b');
  });
}
