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

import 'package:fiber_app/src/tooling/commands/theme/command/theme_flag.dart';
import 'package:fiber_app/src/tooling/shared/command/tool_command.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app_lints/assets.dart' show CommandExit;
import 'package:fiber_app_lints/theme.dart';
import 'package:meta/meta.dart';

/// A command of the theme of the app in the current folder, which reads
/// the values of the theme no file reads (see [UnusedThemeValues]).
///
/// It reads its flags, runs its work, and sets the exit code: 64 for a
/// wrong command line, as the other commands of `fiber_app`.
abstract base class ThemeCommand extends ToolCommand {
  /// A command run by [name].
  const ThemeCommand(super.name);

  /// The flags this command accepts, in the order its usage line lists
  /// them.
  List<ThemeFlag> get acceptedFlags;

  @override
  Future<void> run(List<String> arguments) async {
    final flags = <ThemeFlag>[];
    for (final argument in arguments) {
      final flag = acceptedFlags.where((accepted) => accepted.flag == argument).firstOrNull;
      if (flag == null) {
        stderr
          ..writeln('Unknown argument: $argument.')
          ..writeln(usageWith(<String>[for (final accepted in acceptedFlags) '[${accepted.flag}]'].join(' ')));
        exitCode = CommandExit.usage.code;
        return;
      }
      flags.add(flag);
    }
    exitCode = (await runWith(flags: flags, console: CommandConsole.terminal())).code;
  }

  /// Does the work of the command with the [flags] of its command line,
  /// writing what it does to [console].
  @protected
  Future<CommandExit> runWith({required List<ThemeFlag> flags, required CommandConsole console});

  /// The unused values of the theme of the app in the current folder.
  @protected
  Future<List<UnusedThemeValue>> unusedValues(List<ThemeFlag> flags) =>
      UnusedThemeValues.find(package: Directory.current.path, isIncludingTests: flags.contains(ThemeFlag.includeTest));
}
