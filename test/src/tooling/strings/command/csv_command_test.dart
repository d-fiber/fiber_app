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

import 'package:fiber_app/src/tooling/shared/console/command_console.dart';
import 'package:fiber_app/src/tooling/strings/command/clean_strings_command.dart';
import 'package:fiber_app/src/tooling/strings/command/csv_command.dart';
import 'package:fiber_app/src/tooling/strings/command/generate_strings_command.dart';
import 'package:fiber_app/src/tooling/strings/command/unused_strings_command.dart';
import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

const String _csvPath = 'lib/src/common/strings/strings.csv';

/// A new package folder holding [files], each path from the package.
String _packageWith(Map<String, String> files) {
  final package = Directory.systemTemp.createTempSync('csv_command_test').path;
  addTearDown(() => Directory(package).deleteSync(recursive: true));
  for (final MapEntry(key: path, value: content) in files.entries) {
    File(p.join(package, path))
      ..createSync(recursive: true)
      ..writeAsStringSync(content);
  }
  return package;
}

/// What a command wrote, and how it ended.
final class _Outcome {
  final CommandExit exit;
  final String out;
  final String err;

  const _Outcome({required this.exit, required this.out, required this.err});
}

/// Runs [command] with [arguments] in the package at [project], on buffers.
Future<_Outcome> _execute({
  required CsvCommand command,
  required List<String> arguments,
  required String project,
}) async {
  final out = StringBuffer();
  final err = StringBuffer();
  final exit = await command.execute(
    arguments: arguments,
    project: project,
    console: CommandConsole(out: out, err: err, confirm: (_) => false),
  );
  return _Outcome(exit: exit, out: out.toString(), err: err.toString());
}

void main() {
  test('each usage line lists the options of its command, by its name', () {
    // Arrange
    const commands = [GenerateStringsCommand(), UnusedStringsCommand(), CleanStringsCommand()];

    // Act
    final usages = [for (final command in commands) command.usage];

    // Assert
    expect(usages, [
      'Usage: dart run fiber_app:strings <strings.csv> [--output <file.dart>]',
      'Usage: dart run fiber_app:strings_unused <strings.csv> [--output <file.dart>] [--include-test] [--fail]',
      'Usage: dart run fiber_app:strings_clean <strings.csv> [--output <file.dart>] [--include-test] [--dry-run] [--yes]',
    ]);
  });

  test('generate writes the getters in the package it is given and ends with success', () async {
    // Arrange
    final package = _packageWith({_csvPath: 'group;id;en\ncommon;next;Next\n'});

    // Act
    final outcome = await _execute(
      command: const GenerateStringsCommand(),
      arguments: const [_csvPath],
      project: package,
    );

    // Assert
    expect(outcome.exit, CommandExit.success);
    expect(outcome.out, 'Wrote 1 strings in 1 groups and 1 languages to lib/gen/app/strings.g.dart\n');
    expect(outcome.err, isEmpty);
    expect(File(p.join(package, 'lib/gen/app/strings.g.dart')).existsSync(), isTrue);
  });

  test('a command line without CSV file prints the usage line and ends with usage', () async {
    // Arrange
    final package = _packageWith({});
    const command = GenerateStringsCommand();

    // Act
    final outcome = await _execute(command: command, arguments: const [], project: package);

    // Assert
    expect(outcome.exit, CommandExit.usage);
    expect(outcome.err, 'Give the CSV file of the strings.\n${command.usage}\n');
  });

  test('a missing CSV file ends with noInput', () async {
    // Arrange
    final package = _packageWith({});

    // Act
    final outcome = await _execute(
      command: const GenerateStringsCommand(),
      arguments: const [_csvPath],
      project: package,
    );

    // Assert
    expect(outcome.exit, CommandExit.noInput);
    expect(outcome.err, startsWith('Cannot read $_csvPath: '));
  });

  test('a CSV file with a mistake ends with dataError', () async {
    // Arrange
    final package = _packageWith({_csvPath: 'group;id;en\ncommon;;Next\n'});

    // Act
    final outcome = await _execute(
      command: const GenerateStringsCommand(),
      arguments: const [_csvPath],
      project: package,
    );

    // Assert
    expect(outcome.exit, CommandExit.dataError);
    expect(outcome.err, startsWith('$_csvPath: '));
  });

  test('unused --fail lists the unused strings and ends with unusedFound', () async {
    // Arrange
    final package = _packageWith({_csvPath: 'group;id;en\ncommon;next;Next\n', 'lib/main.dart': 'void main() {}\n'});

    // Act
    final outcome = await _execute(
      command: const UnusedStringsCommand(),
      arguments: const [_csvPath, '--fail'],
      project: package,
    );

    // Assert
    expect(outcome.exit, CommandExit.unusedFound);
    expect(outcome.out, '1 unused strings:\n  S.common.next\n');
    expect(outcome.err, isEmpty);
  });

  test('unused in a package without lib ends with noInput', () async {
    // Arrange
    final package = _packageWith({_csvPath: 'group;id;en\ncommon;next;Next\n'});
    File(p.join(package, 'lib', 'src', 'common', 'strings', 'strings.csv')).renameSync(p.join(package, 'strings.csv'));
    Directory(p.join(package, 'lib')).deleteSync(recursive: true);

    // Act
    final outcome = await _execute(
      command: const UnusedStringsCommand(),
      arguments: const ['strings.csv'],
      project: package,
    );

    // Assert
    expect(outcome.exit, CommandExit.noInput);
    expect(outcome.err, startsWith('No lib folder in ${p.normalize(p.absolute(package))}: '));
  });

  test('a generated file that cannot be written ends with cannotWrite', () async {
    // Arrange
    final package = _packageWith({_csvPath: 'group;id;en\ncommon;next;Next\n'});
    Directory(p.join(package, 'lib', 'gen', 'app', 'strings.g.dart')).createSync(recursive: true);

    // Act
    final outcome = await _execute(
      command: const GenerateStringsCommand(),
      arguments: const [_csvPath],
      project: package,
    );

    // Assert
    expect(outcome.exit, CommandExit.cannotWrite);
    expect(outcome.err, startsWith('Cannot write ${p.join(package, 'lib/gen/app/strings.g.dart')} ('));
  });

  test('clean with --yes removes the unused rows, writes the getters and lists what it removed', () async {
    // Arrange
    final package = _packageWith({
      _csvPath: 'group;id;en\ncommon;next;Next\ncommon;cancel;Cancel\n',
      'lib/main.dart': 'final label = S.common.next;\n',
    });

    // Act
    final outcome = await _execute(
      command: const CleanStringsCommand(),
      arguments: const [_csvPath, '--yes'],
      project: package,
    );

    // Assert
    expect(outcome.exit, CommandExit.success);
    expect(
      outcome.out,
      '1 rows to remove from $_csvPath:\n'
      '  S.common.cancel\n'
      'Removed 1 rows, wrote lib/gen/app/strings.g.dart\n',
    );
    expect(File(p.join(package, _csvPath)).readAsStringSync(), 'group;id;en\ncommon;next;Next\n');
    expect(File(p.join(package, 'lib/gen/app/strings.g.dart')).readAsStringSync(), isNot(contains('cancel')));
  });

  test('clean without --yes, refused at the prompt, keeps every row', () async {
    // Arrange
    const csv = 'group;id;en\ncommon;next;Next\ncommon;cancel;Cancel\n';
    final package = _packageWith({_csvPath: csv, 'lib/main.dart': 'final label = S.common.next;\n'});

    // Act
    final outcome = await _execute(command: const CleanStringsCommand(), arguments: const [_csvPath], project: package);

    // Assert
    expect(outcome.exit, CommandExit.success);
    expect(outcome.out, isNot(contains('Removed')));
    expect(File(p.join(package, _csvPath)).readAsStringSync(), csv);
  });

  test('clean and unused in a package that uses every string say so and change nothing', () async {
    // Arrange
    const csv = 'group;id;en\ncommon;next;Next\n';
    final package = _packageWith({_csvPath: csv, 'lib/main.dart': 'final label = S.common.next;\n'});

    // Act
    final clean = await _execute(
      command: const CleanStringsCommand(),
      arguments: const [_csvPath, '--yes'],
      project: package,
    );
    final unused = await _execute(
      command: const UnusedStringsCommand(),
      arguments: const [_csvPath, '--fail'],
      project: package,
    );

    // Assert
    expect(clean.out, 'Every string is used: nothing to clean.\n');
    expect(unused.out, 'Every string is used.\n');
    expect(unused.exit, CommandExit.success);
    expect(File(p.join(package, _csvPath)).readAsStringSync(), csv);
  });

  test('a CSV file at the former place ends with noInput and names the place to move it to', () async {
    // Arrange
    final package = _packageWith({'lib/src/common/strings.csv': 'group;id;en\ncommon;next;Next\n'});

    // Act
    final outcome = await _execute(
      command: const GenerateStringsCommand(),
      arguments: const ['lib/src/common/strings.csv'],
      project: package,
    );

    // Assert
    expect(outcome.exit, CommandExit.noInput);
    expect(outcome.err, '${StringsLocation.formerMessage}\n');
    expect(File(p.join(package, 'lib/gen/app/strings.g.dart')).existsSync(), isFalse);
  });
}
