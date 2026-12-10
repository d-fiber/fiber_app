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

import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app_lints/assets.dart';

/// A change a command makes to the app only once it is allowed to: the
/// deletion of unused assets, the removal of unused strings, the move of
/// repeated strings.
///
/// The [CleanMode] of the command line says whether to ask first, to go
/// ahead (`--yes`) or only to show (`--dry-run`); each change asks its own
/// question and says, when it is not made, that nothing changed.
///
/// ```dart
/// if (!ChangeApproval.deletion.isGranted(mode: options.cleanMode, console: console)) {
///   return CommandExit.success;
/// }
/// ```
enum ChangeApproval {
  /// The deletion of files: `Delete them?`.
  deletion(question: 'Delete them?', done: 'deleted'),

  /// The removal of rows: `Remove them?`.
  removal(question: 'Remove them?', done: 'removed'),

  /// The move of rows to another group: `Move them?`.
  move(question: 'Move them?', done: 'moved');

  /// What the command asks on the terminal before making the change.
  final String question;

  /// The change once made, as the end of `Nothing deleted.`.
  final String done;

  const ChangeApproval({required this.question, required this.done});

  /// Whether [mode] lets the command make the change, asking [console]
  /// when it is [CleanMode.ask], and saying on [console] that nothing
  /// changed when it does not.
  bool isGranted({required CleanMode mode, required CommandConsole console}) {
    switch (mode) {
      case .dryRun:
        console.out.writeln('Dry run: nothing $done.');
        return false;
      case .ask when !console.confirm(question):
        console.out.writeln('Nothing $done.');
        return false;
      case .ask || .confirmed:
        return true;
    }
  }
}
