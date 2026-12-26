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

import 'package:fiber_app/src/tooling/commands/strings/csv/csv_decoding.dart';
import 'package:fiber_app_lints/strings.dart';
import 'package:path/path.dart' as p;

/// Writes the groups and the ids of the strings file of an app in
/// snake_case, as fiber_app 6 wants them, before `dart run fiber_app:fix`
/// applies its quick fixes: `auth;signIn;...` becomes `auth;sign_in;...`.
///
/// The getters stay the same (`S.auth.signIn`), so no code changes.
///
/// ```dart
/// StringKeysMigration(Directory.current).run(); // true when the file changed
/// ```
final class StringKeysMigration {
  /// The root of the app.
  final Directory directory;

  /// The migration of the app in [directory].
  const StringKeysMigration(this.directory);

  /// Rewrites the strings file at `lib/src/common/strings/strings.csv`, and
  /// answers whether it changed. An app without that file, or whose file
  /// cannot be read as CSV, is left alone: the build of the strings then
  /// says what is wrong.
  bool run() {
    final file = File(p.join(directory.path, StringsLocation.path));
    if (!file.existsSync()) return false;
    try {
      final before = decodeCsv(file.readAsBytesSync());
      final after = keysInSnakeCase(before);
      if (identical(after, before)) return false;
      file.writeAsStringSync(after);
      return true;
    } on FormatException {
      return false;
    }
  }
}
