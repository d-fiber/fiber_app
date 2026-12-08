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

import 'package:fiber_app/src/tooling/assets/command/clean_assets_command.dart';
import 'package:fiber_app/src/tooling/assets/command/command_console.dart';
import 'package:fiber_app/src/tooling/assets/command/generate_assets_command.dart';
import 'package:fiber_app/src/tooling/assets/command/unused_assets_command.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// What a command printed and how it ended.
final class ScenarioRun {
  /// How the command ended.
  final CommandExit exit;

  /// What it wrote about what it did.
  final String out;

  /// What it wrote about why it stopped, and its warnings.
  final String err;

  /// Creates the run that ended with [exit], having written [out] and
  /// [err].
  const ScenarioRun({required this.exit, required this.out, required this.err});
}

/// A temporary app built for one scenario, deleted after the test, on
/// which the commands of assets run end to end through `execute`.
final class ScenarioProject {
  /// The folder of the app.
  final String path;

  ScenarioProject._(this.path);

  /// Creates an empty app in a new temporary folder.
  factory ScenarioProject.create() {
    final folder = Directory.systemTemp.createTempSync('assets_scenario_');
    addTearDown(() => _deleteWritable(folder));
    return ScenarioProject._(folder.resolveSymbolicLinksSync());
  }

  /// Writes [text] to [file], a path from the app, creating its folders.
  void write({required String file, String text = ''}) {
    File(p.join(path, file))
      ..createSync(recursive: true)
      ..writeAsStringSync(text);
  }

  /// Writes [bytes] to [file], a path from the app, creating its folders.
  void writeBytes({required String file, required List<int> bytes}) {
    File(p.join(path, file))
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes);
  }

  /// Writes each file of [files], a path from the app, with its text.
  void writeAll(Map<String, String> files) {
    for (final MapEntry(key: file, value: text) in files.entries) {
      write(file: file, text: text);
    }
  }

  /// Creates each empty file of [files], paths from the app.
  void touch(List<String> files) {
    for (final file in files) {
      write(file: file);
    }
  }

  /// Creates the folder [folder], a path from the app.
  void folder(String folder) =>
      Directory(p.join(path, folder)).createSync(recursive: true);

  /// Creates the symbolic link [link] to [target], both paths from the
  /// app; [target] may lead out of it (`../shared`).
  void link({required String link, required String target}) {
    final location = p.join(path, link);
    Directory(p.dirname(location)).createSync(recursive: true);
    Link(location).createSync(target);
  }

  /// The text of [file], a path from the app.
  String read(String file) => File(p.join(path, file)).readAsStringSync();

  /// Whether [entry], a path from the app, exists as a file, a folder or a
  /// link.
  bool exists(String entry) =>
      FileSystemEntity.typeSync(p.join(path, entry), followLinks: false) !=
      FileSystemEntityType.notFound;

  /// The paths from the app of every file under [folder], sorted.
  List<String> filesUnder(String folder) {
    final directory = Directory(p.join(path, folder));
    if (!directory.existsSync()) return const [];
    return [
      for (final entity in directory.listSync(recursive: true))
        if (entity is File)
          p.posix.joinAll(p.split(p.relative(entity.path, from: path))),
    ]..sort();
  }

  /// Runs `assets` with [arguments].
  Future<ScenarioRun> assets([List<String> arguments = const []]) => _run(
    command: (console) => const GenerateAssetsCommand().execute(
      arguments: arguments,
      project: path,
      console: console,
    ),
    confirms: false,
  );

  /// Runs `unused` with [arguments].
  Future<ScenarioRun> unused([List<String> arguments = const []]) => _run(
    command: (console) => const UnusedAssetsCommand().execute(
      arguments: arguments,
      project: path,
      console: console,
    ),
    confirms: false,
  );

  /// Runs `clean` with [arguments], answering yes to its question when
  /// [confirms].
  Future<ScenarioRun> clean({
    required List<String> arguments,
    bool confirms = false,
  }) => _run(
    command: (console) => const CleanAssetsCommand().execute(
      arguments: arguments,
      project: path,
      console: console,
    ),
    confirms: confirms,
  );

  /// Runs [command] with a console that answers [confirms], and gathers
  /// what it wrote.
  Future<ScenarioRun> _run({
    required Future<CommandExit> Function(CommandConsole console) command,
    required bool confirms,
  }) async {
    final out = StringBuffer();
    final err = StringBuffer();
    final exit = await command(
      CommandConsole(out: out, err: err, confirm: (_) => confirms),
    );
    return ScenarioRun(exit: exit, out: out.toString(), err: err.toString());
  }

  /// Deletes [folder], making its folders writable first, since a scenario
  /// may leave a read-only one behind.
  static void _deleteWritable(Directory folder) {
    if (!folder.existsSync()) return;
    Process.runSync('chmod', ['-R', 'u+w', folder.path]);
    folder.deleteSync(recursive: true);
  }
}

/// Whether the file system of the temporary folder tells `Logo.png` from
/// `logo.png`.
bool get isCaseSensitive {
  final folder = Directory.systemTemp.createTempSync('assets_case_');
  try {
    File(p.join(folder.path, 'A')).createSync();
    return !File(p.join(folder.path, 'a')).existsSync();
  } finally {
    folder.deleteSync(recursive: true);
  }
}

/// The getters and constants of a generated file, one per line, trimmed:
/// `GenAssetImage get logo => const GenAssetImage('assets/images/logo.png');`.
List<String> gettersOf(String generated) => [
  for (final line in unwrapped(generated).split('\n'))
    if (line.contains(' get ') ||
        (line.trimLeft().startsWith('static const') && !line.contains('> all')))
      line.trim(),
];

/// [generated] with each declaration the formatter wrapped after its `=>`
/// or its `=` joined back on one line, as the tests expect it.
String unwrapped(String generated) => generated.replaceAllMapped(
  RegExp(r'( =>| =)\n\s+'),
  (match) => '${match[1]} ',
);
