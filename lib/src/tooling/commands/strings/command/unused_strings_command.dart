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

import 'package:fiber_app/src/tooling/commands/strings/code/unused_strings.dart';
import 'package:fiber_app/src/tooling/commands/strings/command/csv_command.dart';
import 'package:fiber_app/src/tooling/commands/strings/errors/command_failure.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_option.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_options.dart';
import 'package:fiber_app/src/tooling/shared/command/command_name.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';

/// The `unused` command: lists the strings of the CSV file that the code of
/// the package in the current folder never reaches.
///
/// With `--fail`, finding one ends with [UnusedStringsFound], exit code 1,
/// for a CI step. `dart run fiber_app:strings_unused` runs it.
///
/// ```sh
/// dart run fiber_app:strings_unused assets/strings.csv --include-test --fail
/// # 1 unused strings:
/// #   S.common.cancel
/// ```
final class UnusedStringsCommand extends CsvCommand {
  /// The command, run by [name].
  const UnusedStringsCommand([super.name = const CommandName('fiber_app:strings_unused')]);

  @override
  List<StringOption> get acceptedOptions => const [StringOption.output, StringOption.includeTest, StringOption.fail];

  @override
  Future<void> runWith({
    required StringOptions options,
    required String project,
    required CommandConsole console,
  }) async {
    final unused = await UnusedStrings.find(project: project, options: options);
    if (unused.isEmpty) {
      console.out.writeln('Every string is used.');
      return;
    }
    console.writeList(title: '${unused.length} unused strings:', items: unused.chains);
    if (options.isFailingOnUnused) throw const UnusedStringsFound();
  }
}
