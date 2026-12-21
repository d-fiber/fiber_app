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

import 'package:fiber_app/src/tooling/shared/files/project_path.dart';
import 'package:fiber_app/src/tooling/strings/csv/csv_decoding.dart';
import 'package:fiber_app/src/tooling/strings/errors/command_failure.dart';
import 'package:fiber_app/src/tooling/strings/output/package_file_writer.dart';
import 'package:fiber_app/src/tooling/strings/output/package_format.dart';
import 'package:fiber_app_lints/strings.dart';
import 'package:path/path.dart' as p;

/// The CSV file of the strings, read from the disk: its text, kept to
/// remove rows from it, and its strings.
final class StringsCsv {
  /// The path of the file, as the command line gives it.
  final String path;

  /// The package the command runs in, which [path] and the generated file
  /// are read from.
  final String _project;

  /// The text of the file, as it is on the disk.
  final String text;

  /// The strings of the file.
  final StringTable table;

  const StringsCsv._({required this.path, required this._project, required this.text, required this.table});

  /// The CSV file at [path] in the package at [project], read and checked.
  ///
  /// Throws a [CsvAtFormerPlace] when [path] is the former place of the
  /// CSV file of an app, `lib/src/common/strings.csv`, or names its place
  /// `lib/src/common/strings/strings.csv` while the file is still at the
  /// former one. Throws an [UnreadableCsvFile] when the file cannot be
  /// read, and a [MistakeInCsvFile] when it is not UTF-8 or breaks a rule
  /// of the CSV file of the strings, a group or an id not written in
  /// snake_case included, which `dart run fiber_app:fix` rewrites.
  static Future<StringsCsv> read({required String project, required String path}) async {
    if (_formerPlaceOf(project: project, path: path) case final former?) {
      throw CsvAtFormerPlace(former);
    }
    try {
      final text = decodeCsv(await File(pathInProject(project: project, path: path)).readAsBytes());
      requireKeysInSnakeCase(text);
      return StringsCsv._(path: path, project: project, text: text, table: StringTable.parse(text));
    } on FileSystemException catch (error) {
      throw UnreadableCsvFile(path: path, reason: error.message);
    } on FormatException catch (mistake) {
      throw MistakeInCsvFile(path: path, mistake: mistake);
    }
  }

  /// The CSV file at the former place [path] stands for in the package at
  /// [project], or `null`: [path] itself when it ends with
  /// `lib/src/common/strings.csv`, or that file next to a missing
  /// `lib/src/common/strings/strings.csv` when it exists.
  static String? _formerPlaceOf({required String project, required String path}) {
    final posix = p.split(p.normalize(path)).join('/');
    if (_endsWith(path: posix, suffix: StringsLocation.formerPath)) {
      return path;
    }
    if (!_endsWith(path: posix, suffix: StringsLocation.path) ||
        File(pathInProject(project: project, path: path)).existsSync()) {
      return null;
    }
    final former = posix.substring(0, posix.length - StringsLocation.path.length) + StringsLocation.formerPath;
    return File(pathInProject(project: project, path: former)).existsSync() ? former : null;
  }

  static bool _endsWith({required String path, required String suffix}) => path == suffix || path.endsWith('/$suffix');

  /// This file without the rows of [keys], every other character kept.
  ///
  /// Nothing is written until [save].
  StringsCsv withoutStrings(List<StringKey> keys) {
    final cleaned = withoutRows(csv: text, rows: [for (final key in keys) ?table.rows[key]]);
    return StringsCsv._(path: path, project: _project, text: cleaned, table: StringTable.parse(cleaned));
  }

  /// This file holding [text] instead, which [save] writes.
  StringsCsv withText(String text) =>
      StringsCsv._(path: path, project: _project, text: text, table: StringTable.parse(text));

  /// Writes [text] to the file at [path].
  ///
  /// Throws an [UnwritableFile] when the file cannot be written.
  Future<void> save() => writePackageFile(
    path: pathInProject(project: _project, path: path),
    text: text,
  );

  /// Writes the getters of [table] to the Dart file at [output] in the
  /// package of this file, creating
  /// its folder when needed. Its `Language` implements `TaggedLanguage`
  /// when the package of [output] depends on `fiber_app`.
  ///
  /// Throws an [UnwritableFile] when the file cannot be written.
  Future<void> writeGeneratedFile(String output) async {
    final file = pathInProject(project: _project, path: output);
    final format = await formatLibraryFor(file);
    await writePackageFile(
      path: file,
      text: writeStrings(table: table, csvPath: path, format: format),
    );
  }
}
