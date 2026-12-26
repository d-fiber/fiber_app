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

import 'dart:io';

import 'package:fiber_app/src/tooling/commands/strings/errors/command_failure.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/command_line_exception.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_option.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_options.dart';
import 'package:fiber_app/src/tooling/shared/command/tool_command.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app_lints/strings.dart';
import 'package:meta/meta.dart';

/// A command of `strings`, which works on the CSV file of the strings.
///
/// It reads the command line, runs its work, and reports a
/// [CommandFailure] the same way for every command: its lines on stderr
/// and its exit code. A command only says which options it accepts and
/// what it does with them.
abstract base class CsvCommand extends ToolCommand {
  /// A command run by [name].
  const CsvCommand(super.name);

  /// The options this command accepts, in the order its usage line lists
  /// them.
  List<StringOption> get acceptedOptions;

  /// The line printed after a wrong command line:
  /// `Usage: dart run fiber_app:strings <strings.csv> [--output <file.dart>]`.
  String get usage => usageWith(['<strings.csv>', for (final option in acceptedOptions) option.usage].join(' '));

  /// Runs the command in the current folder with [arguments], the CSV
  /// file then the options, on the terminal, and sets [exitCode] to how it
  /// ended.
  @override
  Future<void> run(List<String> arguments) async {
    final exit = await execute(arguments: arguments, project: '.', console: CommandConsole.terminal());
    exitCode = exit.code;
  }

  /// Runs the command in the package at [project] with [arguments], the
  /// CSV file then the options, both from [project], writing to [console],
  /// and returns how it ended.
  ///
  /// When it cannot do its work, it writes why on the errors of [console]
  /// and returns the [CommandExit] of the [CommandFailure]:
  ///
  /// ```dart
  /// final exit = await const GenerateStringsCommand().execute(
  ///   arguments: const ['lib/src/common/strings/strings.csv'],
  ///   project: 'path/to/app',
  ///   console: CommandConsole(out: out, err: err, confirm: (_) => false),
  /// );
  /// ```
  Future<CommandExit> execute({
    required List<String> arguments,
    required String project,
    required CommandConsole console,
  }) async {
    try {
      await runWith(options: _optionsOf(arguments), project: project, console: console);
      return CommandExit.success;
    } on CommandFailure catch (failure) {
      return failure.reportTo(console);
    }
  }

  /// Does the work of the command in the package at [project] with the
  /// [options] of its command line, writing what it does to [console].
  ///
  /// Throws a [CommandFailure] to stop with an error.
  @protected
  Future<void> runWith({required StringOptions options, required String project, required CommandConsole console});

  StringOptions _optionsOf(List<String> arguments) {
    try {
      return StringOptions.parse(arguments: arguments, accepted: acceptedOptions);
    } on CommandLineException catch (mistake) {
      throw WrongCommandLine(mistake: mistake, usage: usage);
    }
  }
}
