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

import 'package:fiber_app/src/strings/command/clean/clean_mode.dart';
import 'package:fiber_app/src/strings/command/options/command_line_exception.dart';
import 'package:fiber_app/src/strings/command/options/string_option.dart';
import 'package:fiber_app/src/strings/command/options/string_options.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../strings/support/refusals.dart';

void main() {
  StringOptions parse(List<String> arguments) =>
      StringOptions.parse(arguments: arguments, accepted: StringOption.values);

  test('a dry run wins over --yes', () {
    // Arrange
    const arguments = ['strings.csv', '--dry-run', '--yes'];

    // Act
    final options = parse(arguments);

    // Assert
    expect(options.cleanMode, CleanMode.dryRun);
  });

  test('--yes removes without asking, and asking is the default', () {
    // Arrange
    const confirmed = ['strings.csv', '--yes'];
    const plain = ['strings.csv'];

    // Act
    final modes = [parse(confirmed).cleanMode, parse(plain).cleanMode];

    // Assert
    expect(modes, [CleanMode.confirmed, CleanMode.ask]);
  });

  test('reads the CSV file and the options in any order', () {
    // Arrange
    const arguments = ['--output', 'lib/s.g.dart', 'strings.csv', '--fail'];

    // Act
    final options = parse(arguments);

    // Assert
    expect(options.csv, 'strings.csv');
    expect(options.output, 'lib/s.g.dart');
    expect(options.failOnUnused, isTrue);
    expect(options.includeTests, isFalse);
  });

  test('writes lib/gen/strings.g.dart without --output', () {
    // Arrange
    const arguments = ['strings.csv'];

    // Act
    final options = parse(arguments);

    // Assert
    expect(options.output, 'lib/gen/strings.g.dart');
  });

  test('refuses an option the command does not accept', () {
    // Arrange
    const arguments = ['strings.csv', '--yes'];

    // Act
    StringOptions parseForGenerate() => StringOptions.parse(
      arguments: arguments,
      accepted: const [StringOption.output],
    );

    // Assert
    expect(
      parseForGenerate,
      throwsA(isRefusal<UnknownOption>(['Unknown option: --yes.'])),
    );
  });

  test('refuses a command line without CSV file, or with two', () {
    // Arrange
    const missing = ['--fail'];
    const twice = ['a.csv', 'b.csv'];

    // Act
    StringOptions parseMissing() => parse(missing);
    StringOptions parseTwice() => parse(twice);

    // Assert
    expect(parseMissing, throwsA(isA<MissingCsvFile>()));
    expect(parseTwice, throwsA(isRefusal<SecondCsvFile>(['not also b.csv'])));
  });

  test('refuses --output without its value', () {
    // Arrange
    const arguments = ['strings.csv', '--output'];

    // Act
    StringOptions parseWithoutValue() => parse(arguments);

    // Assert
    expect(
      parseWithoutValue,
      throwsA(isRefusal<MissingOptionValue>(['--output needs a value.'])),
    );
  });
}
