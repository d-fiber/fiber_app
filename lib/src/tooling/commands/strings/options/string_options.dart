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

import 'package:fiber_app/src/tooling/commands/strings/options/command_line_exception.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_option.dart';
import 'package:fiber_app_lints/assets.dart';

/// The command line of a command of `strings`: the CSV file, then the
/// options.
final class StringOptions {
  /// The generated file when no `--output` is given, from the root of the
  /// package.
  static const String defaultOutput = 'lib/gen/app/strings.g.dart';

  /// The CSV file of the strings.
  final String csv;

  /// The generated file (`lib/gen/app/strings.g.dart`).
  final String output;

  /// Whether the tests also count as users of the strings.
  final bool isIncludingTests;

  /// Whether finding unused strings makes `unused` fail (for CI).
  final bool isFailingOnUnused;

  /// What `clean` does: ask first, go ahead (`--yes`) or only show
  /// (`--dry-run`).
  final CleanMode cleanMode;

  const StringOptions._({
    required this.csv,
    required this.output,
    required this.isIncludingTests,
    required this.isFailingOnUnused,
    required this.cleanMode,
  });

  /// Reads [arguments]: `<strings.csv>`, then any of the [accepted]
  /// options, in any order.
  ///
  /// Throws a [MissingCsvFile] without a CSV file, a [SecondCsvFile] for a
  /// second one, an [UnknownOption] for an option not [accepted], and a
  /// [MissingOptionValue] for `--output` without its value.
  ///
  /// ```dart
  /// StringOptions.parse(
  ///   arguments: ['assets/strings.csv', '--yes'],
  ///   accepted: StringOption.values,
  /// ).cleanMode; // CleanMode.confirmed
  /// ```
  factory StringOptions.parse({required List<String> arguments, required List<StringOption> accepted}) {
    String? csv;
    final flags = <StringOption>[];
    final values = <StringOption, String>{};
    for (var index = 0; index < arguments.length; index++) {
      final argument = arguments[index];
      if (!argument.startsWith(_optionStart)) {
        if (csv != null) {
          throw SecondCsvFile(argument);
        }
        csv = argument;
        continue;
      }
      final option = _optionOf(argument: argument, accepted: accepted);
      if (!option.isTakingValue) {
        if (!flags.contains(option)) flags.add(option);
        continue;
      }
      index++;
      if (index == arguments.length) {
        throw MissingOptionValue(option);
      }
      values[option] = arguments[index];
    }
    if (csv == null) {
      throw MissingCsvFile();
    }
    return StringOptions._(
      csv: csv,
      output: values[StringOption.output] ?? defaultOutput,
      isIncludingTests: flags.contains(StringOption.includeTest),
      isFailingOnUnused: flags.contains(StringOption.fail),
      cleanMode: CleanMode.of(
        isDryRun: flags.contains(StringOption.dryRun),
        isConfirmed: flags.contains(StringOption.yes),
      ),
    );
  }

  /// The option [argument] names, when it is one of [accepted].
  static StringOption _optionOf({required String argument, required List<StringOption> accepted}) {
    for (final option in accepted) {
      if (option.flag == argument) return option;
    }
    throw UnknownOption(argument);
  }
}

/// How every option starts, which tells it from the CSV file.
const String _optionStart = '--';
