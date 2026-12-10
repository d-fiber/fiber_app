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

import 'package:fiber_app/src/tooling/shared/console/terminal_confirmation.dart';

/// Asks the user [question] and tells whether the answer is yes.
typedef Confirmation = bool Function(String question);

/// Where a command writes and how it asks: the terminal for
/// `dart run fiber_app:assets_clean`, buffers and a fixed answer in a test.
///
/// ```dart
/// final console = CommandConsole(
///   out: StringBuffer(),
///   err: StringBuffer(),
///   confirm: (_) => true,
/// );
/// ```
final class CommandConsole {
  /// Where the command writes what it does.
  final StringSink out;

  /// Where the command writes why it stops, and its warnings.
  final StringSink err;

  /// How the command asks before changing the app.
  final Confirmation confirm;

  /// Creates a console writing what a command does to [out], its errors
  /// to [err], and asking through [confirm].
  const CommandConsole({required this.out, required this.err, required this.confirm});

  /// The console of the terminal: stdout, stderr, and a question asked on
  /// stdin, answered no when there is no terminal.
  CommandConsole.terminal() : this(out: stdout, err: stderr, confirm: confirmOnTerminal);

  /// Writes [title] on [out], then each of [items] on its own line,
  /// indented by two spaces, as the commands list what they found:
  ///
  /// ```text
  /// 2 unused assets:
  ///   assets/old.png
  ///   assets/older.png
  /// ```
  void writeList({required String title, required List<String> items}) {
    out.writeln(title);
    for (final item in items) {
      out.writeln('  $item');
    }
  }
}
