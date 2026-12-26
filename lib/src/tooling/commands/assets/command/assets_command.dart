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

import 'package:fiber_app/src/tooling/commands/assets/input/assets_input.dart';
import 'package:fiber_app/src/tooling/commands/assets/input/assets_input_reader.dart';
import 'package:fiber_app/src/tooling/commands/assets/input/command_access.dart';
import 'package:fiber_app/src/tooling/shared/command/tool_command.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:meta/meta.dart';

/// A command of assets: `generate`, `unused` or `clean`.
///
/// Each command reads and checks the app the same way, then does its own
/// work in [perform]. A wrong command line prints its message and the
/// usage line, and an [AssetsException] its message; both end the command
/// with their exit code instead of a stack trace.
///
/// [run] works on the current folder and the terminal, for `bin/`;
/// [execute] works on any folder with any console, for a test or a tool
/// that runs several commands:
///
/// ```dart
/// final exit = await const GenerateAssetsCommand().execute(
///   arguments: const [],
///   project: 'path/to/app',
///   console: CommandConsole(out: out, err: err, confirm: (_) => false),
/// );
/// ```
abstract base class AssetsCommand extends ToolCommand {
  /// Creates the command, run by [name].
  const AssetsCommand(super.name);

  /// The options the command uses, in the order its usage line shows them
  /// after its name: `[--root <folder>] [--output <file.dart>]`.
  List<AssetOption> get options;

  /// The line printed after a wrong command line:
  /// `Usage: dart run fiber_app:assets [--root <folder>] ...`.
  String get usage => usageWith(AssetOption.usageOf(options));

  /// Whether the command only reads the app or writes in it.
  CommandAccess get access;

  /// Runs the command in the current folder with the options of
  /// [arguments], on the terminal, and sets [exitCode] to how it ended.
  @override
  Future<void> run(List<String> arguments) async {
    final exit = await execute(arguments: arguments, project: '.', console: CommandConsole.terminal());
    exitCode = exit.code;
  }

  /// Runs the command in the app at [project] with the options of
  /// [arguments], writing to [console], and returns how it ended.
  ///
  /// The whole app is checked before anything is written.
  Future<CommandExit> execute({
    required List<String> arguments,
    required String project,
    required CommandConsole console,
  }) async {
    try {
      final input = readAssetsInput(arguments: arguments, project: project, access: access);
      return await perform(input: input, console: console);
    } on FormatException catch (error) {
      console.err
        ..writeln(error.message)
        ..writeln(usage);
      return CommandExit.usage;
    } on AssetsException catch (error) {
      console.err.writeln(error.message);
      return error.exit;
    }
  }

  /// Does the work of the command on [input], read and checked, writing
  /// what it does to [console], and returns how it ended.
  ///
  /// Throws an [AssetsException] when it has to stop.
  @protected
  Future<CommandExit> perform({required AssetsInput input, required CommandConsole console});
}
