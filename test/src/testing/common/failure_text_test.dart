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

import 'package:fiber_app/src/testing/common/failure_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a failed check names the check, the reason and each error', () {
    // Arrange
    const errors = ['builds: 3 > 1', 'frames: 40 > 30'];

    // Act
    final message = describeFailedCheck(check: 'expectBudget', errors: errors, reason: 'add').toString();

    // Assert
    expect(message, 'expectBudget failed (add):\n  builds: 3 > 1\n  frames: 40 > 30\n');
  });

  test('every line is indented, the last one without a line break', () {
    // Arrange
    const lines = ['first', 'second'];

    // Act
    final text = indentLines(lines: lines, indent: '  ');

    // Assert
    expect(text, '  first\n  second');
  });

  test('a word takes an s unless the count is 1', () {
    // Arrange
    const word = 'build';

    // Act
    final words = [
      for (final count in [0, 1, 2]) plural(word: word, count: count),
    ];

    // Assert
    expect(words, ['builds', 'build', 'builds']);
  });

  test('a duration is written in milliseconds', () {
    // Arrange
    const duration = Duration(milliseconds: 1500);

    // Act
    final text = formatMilliseconds(duration);

    // Assert
    expect(text, '1500ms');
  });
}
