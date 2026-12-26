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

/// The `ignore` comments Pigeon writes in a Dart bridge, every one but the `ignore_for_file: type=lint` of its header.
final RegExp _extraIgnore = RegExp(r'^[ \t]*// ignore(_for_file)?: (?!type=lint[ \t]*$).*\n', multiLine: true);

/// An import with a `show` list, its names in the first group.
final RegExp _importShowing = RegExp(r"^import '[^']+' show ([^;]+);\n", multiLine: true);

/// A line that only holds a comment, whose words name nothing the code uses.
final RegExp _commentLine = RegExp(r'^[ \t]*//.*$', multiLine: true);

/// [source], a Dart bridge written by Pigeon, with `// ignore_for_file: type=lint` as its only `ignore` comment.
///
/// Pigeon also ignores `unused_import` and `unused_shown_name`, so each `show` list keeps the names the bridge uses,
/// and an import left with none is dropped. Its `// ignore:` lines name lints, which `type=lint` already covers.
///
/// ```dart
/// withOnlyTypeLintIgnore(
///   "// ignore_for_file: unused_import, unused_shown_name\n"
///   "// ignore_for_file: type=lint\n"
///   "import 'dart:typed_data' show Float64List, Int32List;\n"
///   "Int32List? list;\n",
/// );
/// // "// ignore_for_file: type=lint\n"
/// // "import 'dart:typed_data' show Int32List;\n"
/// // "Int32List? list;\n"
/// ```
String withOnlyTypeLintIgnore(String source) {
  final withoutIgnores = source.replaceAll(_extraIgnore, '');
  final code = withoutIgnores.replaceAll(_importShowing, '').replaceAll(_commentLine, '');
  return withoutIgnores.replaceAllMapped(_importShowing, (import) {
    final names = import[1]!.split(',').map((name) => name.trim());
    final used = names.where((name) => RegExp('\\b$name\\b').hasMatch(code)).toList();
    if (used.isEmpty) return '';
    return import[0]!.replaceFirst(import[1]!, used.join(', '));
  });
}
