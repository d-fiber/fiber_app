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

import 'package:fiber_app/src/tooling/commands/strings/command/csv_command.dart';
import 'package:fiber_app/src/tooling/commands/strings/csv/strings_csv.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_option.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_options.dart';
import 'package:fiber_app/src/tooling/shared/command/command_name.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';

/// The `generate` command: writes the strings of a CSV file as Dart
/// getters, or methods for the texts that write variables
/// (`{i_tasks} New task`), in `lib/gen/app/strings.g.dart` unless
/// `--output` names another file.
///
/// `dart run fiber_app:strings` runs it.
///
/// ```sh
/// dart run fiber_app:strings assets/strings.csv
/// # Wrote 12 strings in 3 groups and 2 languages to lib/gen/app/strings.g.dart
/// ```
final class GenerateStringsCommand extends CsvCommand {
  /// The CSV file of the strings of an app, from its root, which
  /// `dart run fiber_app:build` writes before the other files.
  static const String appCsv = 'lib/src/common/strings/strings.csv';

  /// The command, run by [name].
  const GenerateStringsCommand([super.name = const CommandName('fiber_app:strings')]);

  @override
  List<StringOption> get acceptedOptions => const [StringOption.output];

  @override
  Future<void> runWith({
    required StringOptions options,
    required String project,
    required CommandConsole console,
  }) async {
    final csv = await StringsCsv.read(project: project, path: options.csv);
    await csv.writeGeneratedFile(options.output);
    final table = csv.table;
    console.out.writeln(
      'Wrote ${table.stringCount} strings in ${table.groups.length} groups and '
      '${table.languages.length} languages to ${options.output}',
    );
  }
}
