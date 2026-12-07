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

import 'package:fiber_app/src/strings/command/shared/command_failure.dart';
import 'package:fiber_app/src/strings/command/shared/package_format.dart';
import 'package:fiber_app/src/strings/csv/reading/csv_decoding.dart';
import 'package:fiber_app_lints/strings.dart';

/// The CSV file of the strings, read from the disk: its text, kept to
/// remove rows from it, and its strings.
final class StringsCsv {
  /// The path of the file, as the command line gives it.
  final String path;

  /// The text of the file, as it is on the disk.
  final String text;

  /// The strings of the file.
  final StringTable table;

  const StringsCsv._({
    required this.path,
    required this.text,
    required this.table,
  });

  /// The CSV file at [path], read and checked.
  ///
  /// Throws an [UnreadableCsvFile] when the file cannot be read, and a
  /// [MistakeInCsvFile] when it is not UTF-8 or breaks a rule of the CSV
  /// file of the strings.
  static Future<StringsCsv> read(String path) async {
    try {
      final text = decodeCsv(await File(path).readAsBytes());
      return StringsCsv._(
        path: path,
        text: text,
        table: StringTable.parse(text),
      );
    } on FileSystemException catch (error) {
      throw UnreadableCsvFile(path: path, reason: error.message);
    } on FormatException catch (mistake) {
      throw MistakeInCsvFile(path: path, mistake: mistake);
    }
  }

  /// This file without the rows of [keys], every other character kept.
  ///
  /// Nothing is written until [save].
  StringsCsv withoutStrings(List<StringKey> keys) {
    final cleaned = withoutRows(
      csv: text,
      rows: [for (final key in keys) ?table.rows[key]],
    );
    return StringsCsv._(
      path: path,
      text: cleaned,
      table: StringTable.parse(cleaned),
    );
  }

  /// This file holding [text] instead, which [save] writes.
  StringsCsv withText(String text) =>
      StringsCsv._(path: path, text: text, table: StringTable.parse(text));

  /// Writes [text] to the file at [path].
  Future<void> save() => File(path).writeAsString(text);

  /// Writes the getters of [table] to the Dart file at [output], creating
  /// its folder when needed. Its `Language` implements `TaggedLanguage`
  /// when the package of [output] depends on `fiber_app` or `fiber_format`.
  Future<void> writeGeneratedFile(String output) async {
    final file = File(output);
    final format = await formatLibraryFor(output);
    await file.parent.create(recursive: true);
    await file.writeAsString(
      writeStrings(table: table, csvPath: path, format: format),
    );
  }
}
