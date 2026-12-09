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

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../support/sdk_tools.dart';

/// A temporary package holding [files], each path with its text, deleted
/// after the test.
String packageWith(Map<String, String> files) {
  final package = Directory.systemTemp.createTempSync('strings_');
  addTearDown(() => package.deleteSync(recursive: true));
  for (final MapEntry(key: path, value: text) in files.entries) {
    File(p.join(package.path, path))
      ..createSync(recursive: true)
      ..writeAsStringSync(text);
  }
  return package.path;
}

/// Runs the script [script] of `bin/` with [arguments] in the folder
/// [package], as `dart run fiber_app:<script>` would, and waits for it to
/// end.
Future<ProcessResult> runScript({required String script, required List<String> arguments, required String package}) =>
    Process.run(dartTool, [
      '--packages=${File('.dart_tool/package_config.json').absolute.path}',
      File('bin/$script.dart').absolute.path,
      ...arguments,
    ], workingDirectory: package);
