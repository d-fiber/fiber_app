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
import 'package:fiber_app/src/tooling/shared/command/command_name.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app_lints/assets.dart' show CommandExit;

/// The `unused` command: lists the views no file opens, the providers no
/// view creates, the public members of a provider no view reads, the
/// widgets no screen builds and the constants no other file reads.
/// `dart run fiber_app:code_unused` runs it.
///
/// ```sh
/// dart run fiber_app:code_unused --include-test --fail
/// # 1 unused declarations of the code:
/// #   lib/src/features/tasks/widgets/task_badge.dart:31 TaskBadge: a widget no screen builds
/// ```
final class UnusedCodeCommand extends CodeCommand {
  /// The command, run by [name].
  const UnusedCodeCommand([super.name = const CommandName('fiber_app:code_unused')]);

  @override
  List<CodeFlag> get acceptedFlags => const <CodeFlag>[CodeFlag.includeTest, CodeFlag.fail];

  @override
  Future<CommandExit> runWith({required List<CodeFlag> flags, required CommandConsole console}) async {
    final unused = await unusedDeclarations(flags);
    if (unused.isEmpty) {
      console.out.writeln('Every declaration of the code is used.');
      return CommandExit.success;
    }
    console.writeList(
      title: '${unused.length} unused declarations of the code:',
      items: <String>[for (final declaration in unused) declaration.listed],
    );
    return flags.contains(CodeFlag.fail) ? CommandExit.unusedFound : CommandExit.success;
  }
}
