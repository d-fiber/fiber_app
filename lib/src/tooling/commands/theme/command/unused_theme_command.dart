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

import 'package:fiber_app/src/tooling/commands/theme/command/theme_command.dart';
import 'package:fiber_app/src/tooling/commands/theme/command/theme_flag.dart';
import 'package:fiber_app/src/tooling/shared/command/command_name.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app_lints/assets.dart' show CommandExit;

/// The `unused` command: lists the values the app adds to its theme that
/// no file of `lib/` reads. `dart run fiber_app:theme_unused` runs it.
///
/// ```sh
/// dart run fiber_app:theme_unused --include-test --fail
/// # 1 unused values of the theme:
/// #   Theme.spacing.huge
/// ```
final class UnusedThemeCommand extends ThemeCommand {
  /// The command, run by [name].
  const UnusedThemeCommand([super.name = const CommandName('fiber_app:theme_unused')]);

  @override
  List<ThemeFlag> get acceptedFlags => const <ThemeFlag>[ThemeFlag.includeTest, ThemeFlag.fail];

  @override
  Future<CommandExit> runWith({required List<ThemeFlag> flags, required CommandConsole console}) async {
    final unused = await unusedValues(flags);
    if (unused.isEmpty) {
      console.out.writeln('Every value of the theme is read.');
      return CommandExit.success;
    }
    console.writeList(
      title: '${unused.length} unused values of the theme:',
      items: <String>[for (final value in unused) value.read],
    );
    return flags.contains(ThemeFlag.fail) ? CommandExit.unusedFound : CommandExit.success;
  }
}
