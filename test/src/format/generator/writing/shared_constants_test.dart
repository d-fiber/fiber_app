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

import 'package:fiber_app/src/format/generator/writing/shared_constants.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('writes a value used once in place', () {
    // Arrange
    final constants = SharedConstants();
    final forms = constants.intern(
      kind: .pluralForms,
      expression: "PluralForms(other: 'x')",
    );

    // Act
    final code = constants.render('final a = $forms;');

    // Assert
    expect(code, "final a = PluralForms(other: 'x');\n");
    expect(constants.sharedCount, 0);
  });

  test('declares a value used twice as one shared constant', () {
    // Arrange
    final constants = SharedConstants();
    final first = constants.intern(
      kind: .pluralForms,
      expression: "PluralForms(other: 'x')",
    );
    final second = constants.intern(
      kind: .pluralForms,
      expression: "PluralForms(other: 'x')",
    );

    // Act
    final code = constants.render('final a = [$first, $second];');

    // Assert
    expect(
      code,
      'final a = [_f0, _f0];\n'
      "const PluralForms _f0 = PluralForms(other: 'x');\n",
    );
    expect(constants.sharedCount, 1);
  });
}
