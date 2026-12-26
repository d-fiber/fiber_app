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

import 'package:fiber_app/src/tooling/data/format/errors/cldr_data_exception.dart';
import 'package:fiber_app/src/tooling/data/format/errors/cldr_data_problem.dart';
import 'package:fiber_app/src/tooling/data/format/writing/plural_rule_compiler.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('compiles a rule into a condition on the operands', () {
    // Arrange
    final compiler = PluralRuleCompiler({
      'fr': {'pluralRule-count-one': 'i = 0,1 @integer 0, 1'},
    });

    // Act
    final name = compiler.nameFor('fr_CA');

    // Assert
    expect(name, '_plural0');
    expect(
      compiler.render(),
      'PluralCategory _plural0(PluralOperands o) { '
      'if ((o.i == 0 || o.i == 1)) { return .one; } return .other; }\n',
    );
  });

  test('writes one function for locales that share their rules', () {
    // Arrange
    final compiler = PluralRuleCompiler({
      'de': {'pluralRule-count-one': 'i = 1 and v = 0'},
      'nl': {'pluralRule-count-one': 'i = 1 and v = 0'},
    });

    // Act
    final names = [compiler.nameFor('de'), compiler.nameFor('nl')];

    // Assert
    expect(names, ['_plural0', '_plural0']);
    expect(compiler.count, 1);
  });

  test('asks a range on n for a whole number', () {
    // Arrange
    final compiler = PluralRuleCompiler({
      'xx': {'pluralRule-count-few': 'n = 2..4'},
    });

    // Act
    compiler.nameFor('xx');

    // Assert
    expect(compiler.render(), contains('(o.n >= 2 && o.n <= 4 && o.n % 1 == 0)'));
  });

  test('gives the other category to a language without rules', () {
    // Arrange
    final compiler = PluralRuleCompiler({});

    // Act
    compiler.nameFor('zz');

    // Assert
    expect(compiler.withoutRules, ['zz']);
    expect(compiler.render(), contains('{ return .other; }'));
  });

  test('refuses a relation it does not know', () {
    // Arrange
    final compiler = PluralRuleCompiler({
      'xx': {'pluralRule-count-one': 'q = 1'},
    });

    // Act
    void compile() => compiler.nameFor('xx');

    // Assert
    expect(
      compile,
      throwsA(
        isA<CldrDataException>()
            .having((error) => error.problem, 'problem', CldrDataProblem.unknownPluralRelation)
            .having((error) => error.toString(), 'text', 'CldrDataException(unknownPluralRelation): q = 1'),
      ),
    );
  });
}
