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

import 'package:fiber_app/src/tooling/commands/strings/code/package_code.dart';
import 'package:fiber_app/src/tooling/commands/strings/csv/strings_csv.dart';
import 'package:fiber_app/src/tooling/commands/strings/options/string_options.dart';
import 'package:fiber_app_lints/strings.dart';

/// The strings of the CSV file of a command that the code of its package
/// never reaches, which `unused` lists and `clean`
/// removes.
///
/// ```dart
/// final unused = await UnusedStrings.find(project: '.', options: options);
/// unused.chains; // [S.common.cancel]
/// ```
final class UnusedStrings {
  /// The CSV file, as read before anything changes.
  final StringsCsv csv;

  /// The keys of the strings the code never reaches, in the order of the
  /// file.
  final List<StringKey> keys;

  const UnusedStrings._({required this.csv, required this.keys});

  /// The unused strings of the CSV file of [options] in the package at
  /// [project], the code read as [options] select it.
  ///
  /// Throws a `MissingLibFolder` when [project] has no `lib`, before the
  /// CSV file is read, then the failures of [StringsCsv.read].
  static Future<UnusedStrings> find({required String project, required StringOptions options}) async {
    final code = PackageCode.of(project: project, options: options);
    final csv = await StringsCsv.read(project: project, path: options.csv);
    return UnusedStrings._(csv: csv, keys: await code.unusedStringsOf(csv.table));
  }

  /// Whether the code reaches every string.
  bool get isEmpty => keys.isEmpty;

  /// How many strings the code never reaches.
  int get length => keys.length;

  /// The chain of each unused string, as the code would read it:
  /// `S.common.cancel`.
  List<String> get chains => keys.map((key) => key.chain).toList();
}
