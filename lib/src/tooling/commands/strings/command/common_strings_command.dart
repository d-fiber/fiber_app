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
import 'package:fiber_app/src/tooling/commands/strings/errors/command_failure.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_option.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_options.dart';
import 'package:fiber_app/src/tooling/commands/strings/output/package_file_writer.dart';
import 'package:fiber_app/src/tooling/shared/command/change_approval.dart';
import 'package:fiber_app/src/tooling/shared/command/command_name.dart';
import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app/src/tooling/shared/files/dart_files.dart';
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
///
/// The generated file and the Dart files are written before the CSV file,
/// so a file that cannot be written stops it with an [UnwritableFile]
/// while the CSV file still holds the repeated texts: running it again once
/// the file is writable finishes the work.
final class CommonStringsCommand extends CsvCommand {
  /// The command, named [name] in its usage line.
  const CommonStringsCommand([super.name = const CommandName('fiber_app:strings_common')]);

  @override
  List<StringOption> get acceptedOptions => const <StringOption>[
    StringOption.output,
    StringOption.dryRun,
    StringOption.yes,
  ];

  @override
  Future<void> runWith({
    required StringOptions options,
    required String project,
    required CommandConsole console,
  }) async {
    final csv = await StringsCsv.read(project: project, path: options.csv);
    final files = await _dartFiles(project: project, generated: options.output);
    final chains = [for (final source in files.values) StringChains.of(source)];
    if (chains.any((source) => source.isReadingEveryGroup)) {
      console.out.writeln(
        'The code keeps S.languageOf(...) whole, which may read any string: '
        'nothing moved.',
      );
      return;
    }
    final repeated = _movableStrings(csv: csv, chains: chains, console: console);
    if (repeated.isEmpty) {
      console.out.writeln('No text is repeated: nothing to move.');
      return;
    }
    console.writeList(
      title: '${repeated.length} texts to move to common:',
      items: [for (final string in repeated) '${_chainsOf(string)} -> ${string.target.chain}'],
    );
    if (!ChangeApproval.move.isGranted(mode: options.cleanMode, console: console)) return;
    final moved = CommonStrings.of(csv: csv.text, repeated: repeated);
    final written = csv.withText(moved.csv);
    await written.writeGeneratedFile(options.output);
    final renamedFiles = await _renameChains(files: files, renames: moved.renames);
    await written.save();
    console.out.writeln(
      'Moved ${repeated.length} texts to common, renamed them in '
      '$renamedFiles files, wrote ${options.output}',
    );
  }

  /// The repeated strings of [csv] that can move to `common`, given the
  /// [chains] of the code: a string of a group the code reads whole is
  /// kept, and said so on [console].
  static List<RepeatedString> _movableStrings({
    required StringsCsv csv,
    required List<StringChains> chains,
    required CommandConsole console,
  }) {
    final wholeGroups = [for (final source in chains) ...source.wholeGroups];
    final movable = <RepeatedString>[];
    for (final string in RepeatedString.allIn(csv.table)) {
      final whole = string.moved.where((key) => wholeGroups.contains(key.group));
      if (whole.isEmpty) {
        movable.add(string);
      } else {
        console.out.writeln('Kept ${_chainsOf(string)}: the code reads S.${whole.first.group} whole.');
      }
    }
    return movable;
  }

  /// Renames in each of [files], whose text is by path, the chains of
  /// [renames], and returns how many files changed.
  static Future<int> _renameChains({
    required Map<String, String> files,
    required Map<StringKey, StringKey> renames,
  }) async {
    var renamedFiles = 0;
    for (final MapEntry(key: path, value: source) in files.entries) {
      final renamed = StringChains.of(source).renamed(renames);
      if (renamed != source) {
        await writePackageFile(path: path, text: renamed);
        renamedFiles++;
      }
    }
    return renamedFiles;
  }

  /// The chains of the rows of [string], separated by commas.
  static String _chainsOf(RepeatedString string) => string.keys.map((key) => key.chain).join(', ');

  /// The text of every Dart file of `lib/` and `test/` of the package at
  /// [project], by path as the command reaches it (`lib/main.dart` from the
  /// package itself), the generated file of the strings left out.
  static Future<Map<String, String>> _dartFiles({required String project, required String generated}) async => {
    for (final file in dartFilesOf(project: project, folders: const ['lib', 'test'], generated: generated))
      p.normalize(file.path): await file.readAsString(),
  };
}
