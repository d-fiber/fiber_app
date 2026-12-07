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

import 'package:fiber_app/src/strings/command/clean/clean_mode.dart';
import 'package:fiber_app/src/strings/command/clean/confirmation.dart';
import 'package:fiber_app/src/strings/command/options/string_option.dart';
import 'package:fiber_app/src/strings/command/options/string_options.dart';
import 'package:fiber_app/src/strings/command/shared/command_name.dart';
import 'package:fiber_app/src/strings/command/shared/csv_command.dart';
import 'package:fiber_app/src/strings/command/shared/package_code.dart';
import 'package:fiber_app/src/strings/command/shared/strings_csv.dart';

/// The `clean` command: removes from the CSV file the rows of the strings
/// the code of the package in the current folder never reaches, every
/// other character of the file kept, then generates the strings again.
///
/// It asks on the terminal first, unless `--yes` is given; `--dry-run`
/// only lists the rows, even with `--yes` (see [CleanMode]).
/// `dart run fiber_app:strings_clean` runs it.
///
/// ```sh
/// dart run fiber_app:strings_clean assets/strings.csv --yes
/// # 1 rows to remove from assets/strings.csv:
/// #   S.common.cancel
/// # Removed 1 rows, wrote lib/gen/strings.g.dart
/// ```
final class CleanStringsCommand extends CsvCommand {
  /// The command, run by [name].
  const CleanStringsCommand([
    super.name = const CommandName('fiber_app:strings_clean'),
  ]);

  @override
  List<StringOption> get acceptedOptions => const [
    StringOption.output,
    StringOption.includeTest,
    StringOption.dryRun,
    StringOption.yes,
  ];

  @override
  Future<void> runWith(StringOptions options) async {
    final code = PackageCode.inCurrentFolder(options);
    final csv = await StringsCsv.read(options.csv);
    final unused = await code.unusedStringsOf(csv.table);
    if (unused.isEmpty) {
      stdout.writeln('Every string is used: nothing to clean.');
      return;
    }
    stdout.writeln('${unused.length} rows to remove from ${csv.path}:');
    for (final key in unused) {
      stdout.writeln('  ${key.chain}');
    }
    switch (options.cleanMode) {
      case .dryRun:
        stdout.writeln('Dry run: nothing removed.');
        return;
      case .ask when !confirm('Remove them?'):
        stdout.writeln('Nothing removed.');
        return;
      case .ask || .confirmed:
        break;
    }
    final cleaned = csv.withoutStrings(unused);
    await cleaned.save();
    await cleaned.writeGeneratedFile(options.output);
    stdout.writeln('Removed ${unused.length} rows, wrote ${options.output}');
  }
}
