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

import 'package:fiber_app/src/tooling/commands/code/command/code_command.dart';
import 'package:fiber_app/src/tooling/commands/code/command/code_flag.dart';
import 'package:fiber_app/src/tooling/shared/command/change_approval.dart';
import 'package:fiber_app/src/tooling/shared/command/command_name.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app_lints/assets.dart' show CleanMode, CommandExit;
import 'package:fiber_app_lints/code.dart';

/// The `clean` command: after asking, removes the widgets no screen builds,
/// with their file and its imports, and the constants no code reads, and
/// makes private the constants only their own file reads. It goes again
/// until nothing is left, since a constant read only by a removed widget is
/// unused in turn. `dart run fiber_app:code_clean` runs it.
///
/// The views no file opens, the providers no view creates and the public
/// members no view reads are left to be changed by hand: whether a screen
/// is still needed, or a member becomes private, is a choice.
///
/// ```sh
/// dart run fiber_app:code_clean --yes
/// # 1 unused declarations clean changes:
/// #   lib/src/features/tasks/widgets/task_badge.dart:31 TaskBadge: a widget no screen builds
/// # Changed 1 declarations.
/// ```
final class CleanCodeCommand extends CodeCommand {
  /// The most rounds of changes, each finding what the one before left
  /// unused.
  static const int _rounds = 10;

  /// The command, run by [name].
  const CleanCodeCommand([super.name = const CommandName('fiber_app:code_clean')]);

  @override
  List<CodeFlag> get acceptedFlags => const <CodeFlag>[CodeFlag.includeTest, CodeFlag.dryRun, CodeFlag.yes];

  @override
  Future<CommandExit> runWith({required List<CodeFlag> flags, required CommandConsole console}) async {
    final unused = await unusedDeclarations(flags);
    var cleaned = _cleanedOf(unused);
    final byHand = unused.length - cleaned.length;
    if (byHand > 0) {
      console.out.writeln('$byHand unused declarations to change by hand: fiber code unused lists them.');
    }
    if (cleaned.isEmpty) {
      console.out.writeln('Nothing to clean.');
      return CommandExit.success;
    }
    console.writeList(
      title: '${cleaned.length} unused declarations clean changes:',
      items: <String>[for (final declaration in cleaned) declaration.listed],
    );
    final mode = CleanMode.of(isDryRun: flags.contains(CodeFlag.dryRun), isConfirmed: flags.contains(CodeFlag.yes));
    if (!ChangeApproval.removal.isGranted(mode: mode, console: console)) return CommandExit.success;
    var changed = 0;
    for (var round = 0; round < _rounds && cleaned.isNotEmpty; round++) {
      CodeChange.apply(<CodeChange>[for (final declaration in cleaned) ...declaration.changes]);
      changed += cleaned.length;
      cleaned = _cleanedOf(await unusedDeclarations(flags));
      for (final declaration in cleaned) {
        console.out.writeln('  ${declaration.listed}, once the others changed');
      }
    }
    console.out.writeln('Changed $changed declarations.');
    return CommandExit.success;
  }

  /// The declarations of [unused] that `clean` changes.
  static List<UnusedDeclaration> _cleanedOf(List<UnusedDeclaration> unused) => <UnusedDeclaration>[
    for (final declaration in unused)
      if (declaration.changes.isNotEmpty) declaration,
  ];
}
