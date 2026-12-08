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

import 'package:fiber_app/src/tooling/strings/clean/confirmation.dart';
import 'package:fiber_app/src/tooling/strings/options/string_option.dart';
import 'package:fiber_app/src/tooling/strings/options/string_options.dart';
import 'package:fiber_app/src/tooling/strings/shared/command_name.dart';
import 'package:fiber_app/src/tooling/strings/shared/csv_command.dart';
import 'package:fiber_app/src/tooling/strings/shared/strings_csv.dart';
import 'package:fiber_app_lints/strings.dart';
import 'package:path/path.dart' as p;

/// Moves every text written on more than one row of the CSV file to one
/// row of the group `common`, renames the chains `S.<group>.<id>` of
/// `lib/` and `test/` that read the old rows, then generates the strings
/// again. Asks before changing anything.
///
/// ```sh
/// dart run fiber_app:strings_common lib/src/common/strings/strings.csv            # asks first
/// dart run fiber_app:strings_common lib/src/common/strings/strings.csv --dry-run  # shows only
/// dart run fiber_app:strings_common lib/src/common/strings/strings.csv --yes      # for CI
/// ```
///
/// A string of a group that some code reads whole, as `final texts =
/// S.tasks;`, stays where it is: moving it would break that code.
final class CommonStringsCommand extends CsvCommand {
  /// The command, named [name] in its usage line.
  const CommonStringsCommand([
    super.name = const CommandName('fiber_app:strings_common'),
  ]);

  @override
  List<StringOption> get acceptedOptions => const <StringOption>[
    StringOption.output,
    StringOption.dryRun,
    StringOption.yes,
  ];

  @override
  Future<void> runWith(StringOptions options) async {
    final csv = await StringsCsv.read(options.csv);
    final files = await _dartFiles(generated: options.output);
    final chains = [for (final source in files.values) StringChains.of(source)];
    if (chains.any((source) => source.readsEveryGroup)) {
      stdout.writeln(
        'The code keeps S.languageOf(...) whole, which may read any string: '
        'nothing moved.',
      );
      return;
    }
    final wholeGroups = {for (final source in chains) ...source.wholeGroups};
    final repeated = <RepeatedString>[];
    for (final string in RepeatedString.allIn(csv.table)) {
      final whole = string.moved.where(
        (key) => wholeGroups.contains(key.group),
      );
      if (whole.isEmpty) {
        repeated.add(string);
      } else {
        stdout.writeln(
          'Kept ${string.keys.map((key) => key.chain).join(', ')}: the code '
          'reads S.${whole.first.group} whole.',
        );
      }
    }
    if (repeated.isEmpty) {
      stdout.writeln('No text is repeated: nothing to move.');
      return;
    }
    stdout.writeln('${repeated.length} texts to move to common:');
    for (final string in repeated) {
      stdout.writeln(
        '  ${string.keys.map((key) => key.chain).join(', ')} -> '
        '${string.target.chain}',
      );
    }
    switch (options.cleanMode) {
      case .dryRun:
        stdout.writeln('Dry run: nothing moved.');
        return;
      case .ask when !confirm('Move them?'):
        stdout.writeln('Nothing moved.');
        return;
      case .ask || .confirmed:
        break;
    }
    final moved = CommonStrings.of(csv: csv.text, repeated: repeated);
    final written = csv.withText(moved.csv);
    await written.save();
    var renamedFiles = 0;
    for (final MapEntry(key: path, value: source) in files.entries) {
      final renamed = StringChains.of(source).renamed(moved.renames);
      if (renamed != source) {
        await File(path).writeAsString(renamed);
        renamedFiles++;
      }
    }
    await written.writeGeneratedFile(options.output);
    stdout.writeln(
      'Moved ${repeated.length} texts to common, renamed them in '
      '$renamedFiles files, wrote ${options.output}',
    );
  }

  /// The text of every Dart file of `lib/` and `test/`, by path, the
  /// generated file of the strings left out.
  static Future<Map<String, String>> _dartFiles({
    required String generated,
  }) async {
    final skipped = p.normalize(generated);
    final files = <String, String>{};
    for (final folder in const <String>['lib', 'test']) {
      final directory = Directory(folder);
      if (!directory.existsSync()) continue;
      await for (final entity in directory.list(recursive: true)) {
        if (entity is File &&
            entity.path.endsWith('.dart') &&
            p.normalize(entity.path) != skipped) {
          files[entity.path] = await entity.readAsString();
        }
      }
    }
    return files;
  }
}
