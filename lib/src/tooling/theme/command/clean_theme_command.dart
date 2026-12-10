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

import 'package:fiber_app/src/tooling/shared/command/change_approval.dart';
import 'package:fiber_app/src/tooling/shared/command/command_name.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app/src/tooling/theme/command/theme_command.dart';
import 'package:fiber_app/src/tooling/theme/command/theme_flag.dart';
import 'package:fiber_app_lints/assets.dart' show CleanMode, CommandExit;
import 'package:fiber_app_lints/theme.dart';

/// The `clean` command: after asking, removes the values of the theme no
/// file reads, again until none is left, since a value read only by a
/// removed one is unused in turn. `dart run fiber_app:theme_clean` runs it.
///
/// The generated widgets still have a constructor for each removed space
/// or style, which reads it: run `fiber build` after it, as
/// `fiber theme clean` does.
///
/// ```sh
/// dart run fiber_app:theme_clean --yes
/// # 1 unused values of the theme:
/// #   Theme.spacing.huge
/// # Removed 1 values: run fiber build to write the widgets again.
/// ```
final class CleanThemeCommand extends ThemeCommand {
  /// The most rounds of removal, each finding the values the one before
  /// left unread.
  static const int _rounds = 10;

  /// The command, run by [name].
  const CleanThemeCommand([super.name = const CommandName('fiber_app:theme_clean')]);

  @override
  List<ThemeFlag> get acceptedFlags => const <ThemeFlag>[ThemeFlag.includeTest, ThemeFlag.dryRun, ThemeFlag.yes];

  @override
  Future<CommandExit> runWith({required List<ThemeFlag> flags, required CommandConsole console}) async {
    var unused = await unusedValues(flags);
    if (unused.isEmpty) {
      console.out.writeln('Every value of the theme is read: nothing to clean.');
      return CommandExit.success;
    }
    console.writeList(
      title: '${unused.length} unused values of the theme:',
      items: <String>[for (final value in unused) value.read],
    );
    final mode = CleanMode.of(isDryRun: flags.contains(ThemeFlag.dryRun), isConfirmed: flags.contains(ThemeFlag.yes));
    if (!ChangeApproval.removal.isGranted(mode: mode, console: console)) return CommandExit.success;
    var removed = 0;
    for (var round = 0; round < _rounds && unused.isNotEmpty; round++) {
      UnusedThemeValues.remove(unused);
      removed += unused.length;
      unused = await unusedValues(flags);
      for (final value in unused) {
        console.out.writeln('  ${value.read}, read only by a removed value');
      }
    }
    console.out.writeln('Removed $removed values: run fiber build to write the widgets again.');
    return CommandExit.success;
  }
}
