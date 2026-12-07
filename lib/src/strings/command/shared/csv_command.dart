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

import 'package:fiber_app/src/strings/command/options/command_line_exception.dart';
import 'package:fiber_app/src/strings/command/options/string_option.dart';
import 'package:fiber_app/src/strings/command/options/string_options.dart';
import 'package:fiber_app/src/strings/command/shared/command_failure.dart';
import 'package:fiber_app/src/strings/command/shared/command_name.dart';
import 'package:meta/meta.dart';

/// A command of `strings`, which works on the CSV file of the strings.
///
/// It reads the command line, runs its work, and reports a
/// [CommandFailure] the same way for every command: its lines on stderr
/// and its exit code. A command only says which options it accepts and
/// what it does with them.
abstract base class CsvCommand {
  /// The name the usage line shows.
  final CommandName name;

  /// A command run by [name].
  const CsvCommand(this.name);

  /// The options this command accepts, in the order its usage line lists
  /// them.
  List<StringOption> get acceptedOptions;

  /// The line printed after a wrong command line:
  /// `Usage: dart run fiber_app:strings <strings.csv> [--output <file.dart>]`.
  String get usage => [
    'Usage: dart run $name <strings.csv>',
    for (final option in acceptedOptions) option.usage,
  ].join(' ');

  /// Runs the command with [arguments]: the CSV file, then the options.
  ///
  /// Writes what it did on stdout. When it cannot do its work, writes why on
  /// stderr and sets the exit code (see `CommandExit`).
  Future<void> run(List<String> arguments) async {
    try {
      await runWith(_optionsOf(arguments));
    } on CommandFailure catch (failure) {
      failure.report();
    }
  }

  /// Does the work of the command with the [options] of its command line.
  ///
  /// Throws a [CommandFailure] to stop with an error.
  @protected
  Future<void> runWith(StringOptions options);

  StringOptions _optionsOf(List<String> arguments) {
    try {
      return StringOptions.parse(
        arguments: arguments,
        accepted: acceptedOptions,
      );
    } on CommandLineException catch (mistake) {
      throw WrongCommandLine(mistake: mistake, usage: usage);
    }
  }
}
