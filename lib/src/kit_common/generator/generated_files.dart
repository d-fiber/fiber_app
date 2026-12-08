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

/// Formats the generated files at [paths] with `dart format`, as the
/// analyzer of the package expects, so a file written again with the same
/// data stays byte for byte the same.
///
/// A failure of the formatter is printed on the error output and the files
/// stay as they were written.
///
/// ```dart
/// await formatGeneratedFiles(['lib/src/currency/currency.g.dart']);
/// ```
Future<void> formatGeneratedFiles(List<String> paths) async {
  final result = await Process.run(Platform.resolvedExecutable, [
    'format',
    ...paths,
  ]);
  if (result.exitCode != 0) {
    stderr.writeln(result.stderr);
  }
}

/// Prints the size of each generated file at [paths], so a run shows when
/// a file grows.
///
/// ```dart
/// printGeneratedSizes(['lib/src/currency/currency.g.dart']);
/// // lib/src/currency/currency.g.dart: 14 KB.
/// ```
void printGeneratedSizes(List<String> paths) {
  for (final path in paths) {
    final kilobytes = (File(path).lengthSync() / 1024).toStringAsFixed(0);
    stdout.writeln('$path: $kilobytes KB.');
  }
}
