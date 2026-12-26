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

import 'package:fiber_app/src/tooling/shared/code/dart_string_literal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every style escapes a quote, a backslash and a dollar', () {
    // Arrange
    const text = r"l'an \ $5";
    const styles = [DartStringLiteral.plain, DartStringLiteral.visible, DartStringLiteral.source];

    // Act
    final literals = styles.map((style) => style.of(text)).toList();

    // Assert
    expect(literals, everyElement(r"'l\'an \\ \$5'"));
  });

  test('the plain style keeps an invisible character as it is', () {
    // Arrange
    const text = '1\u00A0h\n';

    // Act
    final literal = DartStringLiteral.plain.of(text);

    // Assert
    expect(literal, "'1\u00A0h\n'");
  });

  test('the visible style writes an invisible character as an escape', () {
    // Arrange
    const text = '1\u00A0h\u200F';

    // Act
    final literal = DartStringLiteral.visible.of(text);

    // Assert
    expect(literal, r"'1\u{A0}h\u{200F}'");
  });

  test('the source style writes a line break and a control character as escapes', () {
    // Arrange
    const text = 'a\nb\r\u0007\u00A0';

    // Act
    final literal = DartStringLiteral.source.of(text);

    // Assert
    expect(
      literal,
      r"'a\nb\r\u{7}"
      "\u00A0'",
    );
  });
}
