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

/// Writes the facets, their mixins, `FacetKind` and the styles of fiber_app from the description of
/// `fiber_app_spec`, and starts the enums and values it describes that have no file yet.
///
/// Run it from the folder of fiber_app after a new version of `fiber_app_spec`:
///
/// ```sh
/// dart run tool/generate_styles.dart
/// ```
///
/// With `--check`, it writes nothing and fails when a file differs from what the description says, which the CI runs
/// on every pull request. The docs the files hold past the summary of the description stay as written: see
/// `tool/styles/doc_comment.dart`.
library;

import 'dart:io';

import 'package:fiber_app_spec/fiber_app_spec.dart';

import 'styles/style_files.dart';

void main(List<String> arguments) {
  final isCheck = arguments.contains('--check');
  final styles = StyleFiles(spec: Spec.current, root: Directory.current.path);
  final files = styles.render();
  final differing = <String>[
    for (final MapEntry(key: path, value: source) in files.entries)
      if (!File(path).existsSync() || File(path).readAsStringSync() != source) path,
  ];
  styles.faults.forEach(stderr.writeln);
  if (isCheck) {
    if (differing.isEmpty && styles.faults.isEmpty) {
      stdout.writeln('The ${files.length} files of the styles match fiber_app_spec.');
      return;
    }
    for (final path in differing) {
      stderr.writeln('$path differs from fiber_app_spec.');
    }
    stderr.writeln('Run dart run tool/generate_styles.dart, then commit the files it writes.');
    exitCode = 1;
    return;
  }
  for (final path in differing) {
    File(path)
      ..createSync(recursive: true)
      ..writeAsStringSync(files[path]!);
    stdout.writeln('Wrote $path.');
  }
  stdout.writeln('${differing.length} of the ${files.length} files of the styles written.');
  if (styles.faults.isNotEmpty) exitCode = 1;
}
